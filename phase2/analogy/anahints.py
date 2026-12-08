"""Analogy hints: for each unproved theorem, the lemmas cited by the proofs of
earlier theorems whose statement aligns with it (consistent constant renaming),
renamed where an earlier theorem has exactly the renamed statement.  Merged
with the graph hints.  Never reads the target's own proof (only --eval does,
to measure recall).

    python3 anahints.py --done f1,f2 --out results/hints_ana.metta [--eval]
"""
import argparse, json, os, re, sys
from transfer import load, align, show
from repair import rename

HERE = os.path.dirname(os.path.abspath(__file__))


def lemmas(t, idx, kind, acc):
    if isinstance(t, list):
        for x in t:
            lemmas(x, idx, kind, acc)
    elif t in idx and kind.get(t) in ("theorem", "axiom"):
        acc.add(t)
    return acc


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--done", default="")
    ap.add_argument("--graph", default=os.path.join(HERE, "results", "hints_graph.metta"))
    ap.add_argument("--out", default=os.path.join(HERE, "results", "hints_ana.metta"))
    ap.add_argument("--max-sources", type=int, default=6)
    ap.add_argument("--eval", action="store_true")
    a = ap.parse_args()
    order, kind, proof, stmt = load()
    idx = {n: i for i, n, k in order}
    done = set()
    for f in filter(None, a.done.split(",")):
        for l in open(f):
            r = json.loads(l)
            if r.get("kernel") == "ok":
                done.add(r["name"])
    by_stmt = {}
    for i, n, k in order:
        if k in ("theorem", "axiom") and n in stmt:
            by_stmt.setdefault(show(stmt[n]), n)
    graph = {}
    for l in open(a.graph, encoding="utf-8"):
        m = re.match(r"\(Hints (\S+) \((.*)\)\)\s*$", l)
        if m:
            graph[m.group(1)] = m.group(2).split()
    theorems = [(i, n) for i, n, k in order if k == "theorem" and n in stmt]
    out, stats = [], []
    for i, n in theorems:
        if n in done:
            continue
        srcs = []
        for j, e in reversed(theorems[:theorems.index((i, n))]):   # nearest first
            sigma = {}
            if align(stmt[e], stmt[n], idx, sigma):
                srcs.append((e, {x: y for x, y in sigma.items() if x != y}))
                if len(srcs) >= a.max_sources:
                    break
        hs = []
        for e, sig in srcs:
            for c in sorted(lemmas(proof[e], idx, kind, set()), key=lambda c: idx[c]):
                rs = show(rename(stmt[c], sig)) if c in stmt else None
                c2 = c if rs is None or rs == show(stmt[c]) else by_stmt.get(rs)
                for d in (c2, c):            # the renamed lemma, and the original
                    if d is not None and idx[d] < i and d not in hs:
                        hs.append(d)
            for b in sig.values():           # the constants it maps to
                if b in idx and idx[b] < i and b not in hs and kind.get(b) in ("theorem", "axiom"):
                    hs.append(b)
        g = graph.get(n, [])
        merged = hs + [x for x in g if x not in hs]
        out.append(f"(Hints {n} ({' '.join(merged)}))\n")
        if a.eval:
            need = {c for c in lemmas(proof[n], idx, kind, set())}
            stats.append((n, bool(srcs), need <= set(g), need <= set(merged), len(merged)))
    open(a.out, "w", encoding="utf-8").writelines(out)
    print(len(out), "hint lines ->", a.out)
    if a.eval:
        print("with an aligned source:", sum(s[1] for s in stats),
              "| all lemmas in graph hints:", sum(s[2] for s in stats),
              "| in merged:", sum(s[3] for s in stats),
              "| newly covered:", sum(s[3] and not s[2] for s in stats))
        json.dump([s for s in stats if s[3] and not s[2]], open(os.path.join(HERE, "results", "ana_new_covered.json"), "w"))


if __name__ == "__main__":
    main()
