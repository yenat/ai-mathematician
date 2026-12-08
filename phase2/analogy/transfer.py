"""Proof transfer by analogy: prove a theorem by renaming the proof of an
earlier theorem whose statement has the same shape.

    python3 transfer.py --out results/transfer.jsonl [--only-unproved PORTFOLIO]

Uses only the target's statement and the library before the target: the
target's own library proof is never read.  For each earlier theorem E whose
statement matches the target's statement up to a consistent renaming of
constants (sigma), the candidate proof is E's proof with sigma applied; lemma
names are renamed by the same symbol pairs (proj0I -> proj1I) when the renamed
lemma exists earlier in the library.  Candidates are written in run.py's
format for verify.py (the MeTTa kernel decides).
"""
import argparse, glob, json, os, re

HERE = os.path.dirname(os.path.abspath(__file__))
BC = os.path.join(HERE, "..", "bc")


def tok(s):
    return re.findall(r"\(|\)|[^\s()]+", s)


def parse(ts, i=0):
    if ts[i] == "(":
        out, i = [], i + 1
        while ts[i] != ")":
            x, i = parse(ts, i)
            out.append(x)
        return out, i + 1
    return ts[i], i + 1


def show(t):
    return "(" + " ".join(show(x) for x in t) + ")" if isinstance(t, list) else t


def load():
    order, kind = [], {}
    for l in open(os.path.join(BC, "lib_order.metta")):
        m = re.match(r"\(Order (\d+) (\S+) (\w+)\)", l)
        if m:
            order.append((int(m[1]), m[2], m[3]))
            kind[m[2]] = m[3]
    proof, stmt = {}, {}
    for f in sorted(glob.glob(os.path.join(BC, "lib_[0-7].metta"))):
        prev = None
        for l in open(f, encoding="utf-8"):
            l = l.strip()
            if l.startswith("(: "):
                prev = parse(tok(l))[0]          # (: PROOF TYPE)
            m = re.match(r"\(= (\S+) (.*)\)$", l)
            if m and prev is not None:
                body = parse(tok(m[2]))[0]
                if show(prev[1]) == show(body):
                    proof[m[1]], stmt[m[1]] = body, prev[2]
                prev = None
    return order, kind, proof, stmt


def align(a, b, idx, sigma):
    """Extend sigma so that a (earlier statement) renamed is b; False if not."""
    if isinstance(a, list) or isinstance(b, list):
        if not (isinstance(a, list) and isinstance(b, list)) or len(a) != len(b):
            return False
        return all(align(x, y, idx, sigma) for x, y in zip(a, b))
    if a in idx and b in idx:                   # two library constants
        if a in sigma:
            return sigma[a] == b
        if b in sigma.values() and a != b:
            return False
        sigma[a] = b
        return True
    return a == b


def rename_name(n, pairs, idx, limit):
    """n with the symbol pairs replaced inside its name, if that name exists earlier."""
    for a, b in pairs:
        if a != b and a in n:
            m = n.replace(a, b)
            if m in idx and idx[m] < limit:
                return m
    return None


def transfer(t, sigma, pairs, idx, limit, missing):
    if isinstance(t, list):
        return [transfer(x, sigma, pairs, idx, limit, missing) for x in t]
    if t in sigma:
        return sigma[t]
    if t in idx:
        if idx[t] < limit:
            r = rename_name(t, pairs, idx, limit)
            return r if r else t
        missing.add(t)
    return t


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=os.path.join(HERE, "results", "transfer.jsonl"))
    ap.add_argument("--only-unproved", default="", help="portfolio jsonl: skip theorems proved there")
    ap.add_argument("--max-sources", type=int, default=5)
    a = ap.parse_args()
    order, kind, proof, stmt = load()
    idx = {n: i for i, n, k in order}
    done = set()
    if a.only_unproved:
        done = {json.loads(l)["name"] for l in open(a.only_unproved)
                if json.loads(l)["status"] == "proved"}
    theorems = [(i, n) for i, n, k in order if k == "theorem" and n in stmt]
    os.makedirs(os.path.dirname(a.out), exist_ok=True)
    rows = []
    for i, n in theorems:
        if n in done:
            continue
        cands = []
        for j, e in theorems:
            if j >= i:
                break
            sigma = {}
            if not align(stmt[e], stmt[n], idx, sigma):
                continue
            pairs = sorted(((x, y) for x, y in sigma.items() if x != y), key=lambda p: -len(p[0]))
            if not pairs:
                continue          # same statement: the earlier theorem itself proves it
            missing = set()
            p = transfer(proof[e], sigma, pairs, idx, i, missing)
            if missing:
                continue          # would cite the target or a later theorem
            cands.append((e, pairs, show(p)))
        for e, pairs, p in cands[-a.max_sources:]:   # nearest earlier sources
            rows.append({"name": n, "index": i, "status": "proved", "depth": 0, "goals": 0,
                         "source": e, "renaming": pairs, "proof": p})
    with open(a.out, "w") as f:
        for r in rows:
            f.write(json.dumps(r, ensure_ascii=False) + "\n")
    print(len(rows), "candidates for", len({r["name"] for r in rows}), "theorems ->", a.out)


if __name__ == "__main__":
    main()
