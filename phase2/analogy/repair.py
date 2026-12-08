"""Transfer + repair: each lemma the source proof cites is replaced by the
earlier theorem whose statement is the lemma's statement under the renaming
(found by statement, not by name); a lemma with no such theorem becomes a hole,
a statement for the backward chainer to prove.

    python3 repair.py [--max-holes N] --out results/repair.jsonl

Rows: name, index, source, renaming, proof (holes as (HOLE k)), holes
[[k, statement], ...].  Uses only statements and the proofs of earlier
theorems: never the target's own proof.
"""
import argparse, json, os, sys
from transfer import load, show, align, HERE


def rename(t, sigma):
    if isinstance(t, list):
        return [rename(x, sigma) for x in t]
    return sigma.get(t, t)


def consts(t, idx, acc):
    if isinstance(t, list):
        for x in t:
            consts(x, idx, acc)
    elif t in idx:
        acc.add(t)
    return acc


def build(pf, sig, limit, depth, idx, kind, stmt, proof, by_stmt, memo):
    """pf with the renaming sig applied; each cited lemma whose statement the
    renaming changes is replaced by the earlier theorem with the renamed
    statement, else (depth > 0) by the lemma's own proof transferred the same
    way, else by a hole (HOLE statement).  None if it would cite the target or
    a later theorem.  Returns (term, [hole statements])."""
    holes = []
    # definitions the renaming maps to a constant with a different body: a
    # lemma whose statement mentions one may unfold it, so its proof can't move
    bad = {a for a, b in sig.items() if a != b and kind.get(a) == "definition"
           and (kind.get(b) != "definition" or show(rename(proof.get(a), sig)) != show(proof.get(b)))}
    def mentions_bad(t):
        return t in bad if not isinstance(t, list) else any(mentions_bad(x) for x in t)
    def lemma(c):
        cs = stmt.get(c)
        if cs is None or kind.get(c) not in ("theorem", "axiom"):
            return c if idx.get(c, 0) < limit else None
        rs = show(rename(cs, sig))
        if rs == show(cs):
            return c if idx[c] < limit else None
        c2 = by_stmt.get(rs)
        if c2 is not None and idx[c2] < limit:
            return c2
        if depth > 0 and kind.get(c) == "theorem" and c in proof and not mentions_bad(cs):
            key = (c, depth)
            if key not in memo:
                memo[key] = build(proof[c], sig, limit, depth - 1, idx, kind, stmt, proof, by_stmt, memo)
            r = memo[key]
            if r is not None and not r[1]:
                return ["SUB", place(r[0], 0)]       # closed, levels from 0
        holes.append(rs)
        return ["HOLE", rs]
    def go(t):
        if isinstance(t, list):
            out = [go(x) for x in t]
            return None if any(x is None for x in out) else out
        if t in sig:
            return sig[t]
        if t in idx:
            return lemma(t)
        return t
    r = go(pf)
    if r is None:
        return None
    return r, list(dict.fromkeys(holes))


def relevel(t, D):
    """Shift every level-named variable _bk of a closed term by D."""
    if isinstance(t, list):
        return [relevel(x, D) for x in t]
    if isinstance(t, str) and t.startswith("_b") and t[2:].isdigit():
        return "_b%d" % (int(t[2:]) + D)
    return t


def place(t, d):
    """Insert the closed sub-proofs (SUB term) at their depth d: the library
    names a variable by the depth of its binder (_bk), so a term built at
    depth 0 is shifted by d.  λ and ∀ bind one level; (-> A B) puts B one deeper."""
    if not isinstance(t, list):
        return t
    if len(t) == 2 and t[0] == "SUB":
        return relevel(t[1], d)
    if len(t) == 3 and t[0] in ("λ", "∀") and isinstance(t[1], list) and len(t[1]) == 3:
        return [t[0], [":", t[1][1], place(t[1][2], d)], place(t[2], d + 1)]
    if len(t) == 3 and t[0] == "->":
        return ["->", place(t[1], d), place(t[2], d + 1)]
    return [place(x, d) for x in t]


def number_holes(t, holes):
    if isinstance(t, list):
        if len(t) == 2 and t[0] == "HOLE":
            return ["HOLE", str(holes.index(t[1]))]
        return [number_holes(x, holes) for x in t]
    return t


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=os.path.join(HERE, "results", "repair.jsonl"))
    ap.add_argument("--only-unproved", default="")
    ap.add_argument("--max-holes", type=int, default=3)
    ap.add_argument("--max-sources", type=int, default=5)
    ap.add_argument("--depth", type=int, default=3, help="levels of lemma transfer")
    a = ap.parse_args()
    order, kind, proof, stmt = load()
    idx = {n: i for i, n, k in order}
    done = set()
    for f in filter(None, a.only_unproved.split(",")):
        for l in open(f):
            r = json.loads(l)
            if r.get("status") == "proved" and r.get("kernel", "ok") == "ok":
                done.add(r["name"])
    by_stmt = {}
    for i, n, k in order:
        if k in ("theorem", "axiom") and n in stmt:
            by_stmt.setdefault(show(stmt[n]), n)          # earliest with that statement
    axiom_stmt = {}
    theorems = [(i, n) for i, n, k in order if k == "theorem" and n in stmt]
    rows, nh = [], {}
    for i, n in theorems:
        if n in done:
            continue
        cands = []
        for j, e in theorems:
            if j >= i:
                break
            sigma = {}
            if not align(stmt[e], stmt[n], idx, sigma) or all(x == y for x, y in sigma.items()):
                continue
            sig = {x: y for x, y in sigma.items() if x != y}
            res = build(proof[e], sig, i, a.depth, idx, kind, stmt, proof, by_stmt, {})
            if res is None:
                continue
            p, holes = res
            if len(holes) > a.max_holes:
                continue
            cands.append({"name": n, "index": i, "status": "proved", "depth": 0, "goals": 0,
                          "source": e, "renaming": sorted(sig.items()),
                          "holes": [[k, h] for k, h in enumerate(holes)],
                          "proof": show(place(number_holes(p, holes), 0))})
            continue
            sub, holes, ok = dict(sig), [], True
            for c in sorted(consts(proof[e], idx, set())):
                if c in sig or kind.get(c) not in ("theorem", "axiom"):
                    if kind.get(c) == "definition" or c in sig:
                        continue
                if kind.get(c) not in ("theorem", "axiom") or c not in stmt and kind.get(c) == "theorem":
                    continue
                cs = stmt.get(c)
                if cs is None:
                    continue
                rs = rename(cs, sig)
                if show(rs) == show(cs):
                    if idx[c] >= i:
                        ok = False
                    continue                     # lemma unaffected by the renaming
                c2 = by_stmt.get(show(rs))
                if c2 is not None and idx[c2] < i:
                    sub[c] = c2
                else:
                    k = len(holes)
                    sub[c] = ["HOLE", str(k)]
                    holes.append([k, show(rs)])
            # definitions/constants that the renaming does not cover must be earlier
            if not ok or len(holes) > a.max_holes:
                continue
            def apply(t):
                if isinstance(t, list):
                    return [apply(x) for x in t]
                return sub.get(t, t)
            p = apply(proof[e])
            if any(c in idx and idx[c] >= i for c in consts(p, idx, set())):
                continue
            cands.append({"name": n, "index": i, "status": "proved", "depth": 0, "goals": 0,
                          "source": e, "renaming": sorted(sig.items()), "holes": holes,
                          "proof": show(p)})
        cands.sort(key=lambda r: (len(r["holes"]), -idx[r["source"]]))
        rows += cands[:a.max_sources]
        if cands:
            nh[n] = len(cands[0]["holes"])
    os.makedirs(os.path.dirname(a.out), exist_ok=True)
    with open(a.out, "w") as f:
        for r in rows:
            f.write(json.dumps(r, ensure_ascii=False) + "\n")
    from collections import Counter
    print(len(rows), "candidates for", len(nh), "theorems; best candidate's holes:", sorted(Counter(nh.values()).items()))


if __name__ == "__main__":
    main()
