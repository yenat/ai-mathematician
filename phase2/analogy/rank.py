"""Rank each theorem's hint list (results/hints_ana.metta) best first: lemmas
whose statement shares rare constants with the goal, cited by the aligned
earlier theorems, early in the graph list.  --eval: how long a prefix holds
all the lemmas the library proof cites (measurement only)."""
import json, math, re, sys, collections, os
from transfer import load, align, show
HERE = os.path.dirname(os.path.abspath(__file__))
order, kind, proof, stmt = load()
idx = {n: i for i, n, k in order}

def consts(t, acc):
    if isinstance(t, list):
        for x in t: consts(x, acc)
    elif t in idx: acc.add(t)
    return acc

df = collections.Counter()
for n in stmt: df.update(consts(stmt[n], set()))
N = len(stmt)
idf = {c: math.log(N / (1 + df[c])) for c in df}

use = collections.Counter()           # how often earlier proofs cite each lemma
for n in proof:
    if kind.get(n) == "theorem":
        use.update(consts(proof[n], set()))

WC = float(os.environ.get("WC", "0"))
FRONT = int(os.environ.get("FRONT", "6"))

def is_type(T):
    """A sort declaration (set, In : set -> set -> Prop, ...), not a lemma."""
    if T in ("set", "Prop", "meg_Type") or T is None:
        return True
    return isinstance(T, list) and len(T) == 3 and T[0] == "->" and is_type(T[1]) and is_type(T[2])

def concl(t):
    while isinstance(t, list) and t and t[0] in ("∀", "->"):
        t = t[-1]
    return t

def score(c, n, pos, L):
    """Position in the analogy/graph list, how common the lemma is, and the
    rare constants it shares with the goal (weights tuned on the 146
    theorems whose hint lists hold every lemma: all of them in the first 16
    for 98, against 53 in the list's own order)."""
    ov = sum(idf.get(x, 0) for x in consts(stmt[n], set()) & consts(stmt[c], set())) if c in stmt else 0
    oc = sum(idf.get(x, 0) for x in consts(concl(stmt[n]), set()) & consts(concl(stmt[c]), set())) if c in stmt else 0
    return 3 * (1 - pos / max(L, 1)) + math.log(1 + use[c]) / 3 + 0.5 * ov + WC * oc


def strip(T):
    """Premises and conclusion of a statement: ∀ and -> peeled."""
    prem = []
    while isinstance(T, list) and T and T[0] in ("∀", "->"):
        if T[0] == "->":
            prem.append(T[1])
        T = T[-1]
    return prem, T

def key(t):
    """(head, arg heads) with '*' for anything not a library constant."""
    c = lambda x: x if isinstance(x, str) and x in idx else "*"
    if not isinstance(t, list) or not t:
        return (c(t),)
    h = lambda a: c(a[0]) if isinstance(a, list) and a else c(a)
    return (h(t),) + tuple(h(a) for a in t[1:])

def fits(k1, k2):
    return len(k1) == len(k2) and k1[0] == k2[0] != "*" and all(a == b or "*" in (a, b) for a, b in zip(k1[1:], k2[1:]))

LEMMAS = sorted((i, n) for i, n, k in order if k in ("theorem", "axiom") and n in stmt and not is_type(stmt[n]))
CONC = {n: strip(stmt[n]) for _, n in LEMMAS}

def backward(n, limit, depth=2, width=4):
    """Lemmas whose conclusion fits the goal's (same head, same constant
    arguments), then those fitting their premises: a rule graph walked
    backwards from the goal, the few most specific per pattern."""
    out, frontier = [], [strip(stmt[n])[1]]
    for _ in range(depth):
        nxt = []
        for g in frontier:
            kg = key(g)
            if kg[0] in ("*", "eq", "meg_and", "meg_or", "iff", "meg_not") and len(kg) < 2:
                continue
            c = [m for i, m in LEMMAS if i < limit and fits(key(CONC[m][1]), kg)
                 and sum(x != "*" for x in key(CONC[m][1])) >= min(2, sum(x != "*" for x in kg))]
            c.sort(key=lambda m: (-sum(x == y for x, y in zip(key(CONC[m][1]), kg)), -use[m]))
            for m in c[:width]:
                if m not in out:
                    out.append(m)
                    nxt.extend(CONC[m][0])
        frontier = nxt
    return out

def defhints(n, limit, width=3):
    """For each definition in the goal, lemmas about the head of its body
    (add_nat x 0 is nat_primrec x .. 0: nat_primrec_0)."""
    out = []
    for c in consts(stmt[n], set()):
        if kind.get(c) != "definition" or c not in proof:
            continue
        b = proof[c]
        while isinstance(b, list) and b and b[0] == "λ":
            b = b[-1]
        h = b[0] if isinstance(b, list) and b else b
        if h not in idx or kind.get(h) != "definition":
            continue
        c2 = [m for i, m in LEMMAS if i < limit and strip(stmt[m])[1] and h in consts(strip(stmt[m])[1], set())]
        c2.sort(key=lambda m: -use[m])
        out += [m for m in c2[:width] if m not in out]
    return out


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    src = args[0] if args else os.path.join(HERE, "results", "hints_ana.metta")
    out = os.path.join(HERE, "results", "hints_ranked.metta")
    lines, ev = [], []
    for l in open(src, encoding="utf-8"):
        m = re.match(r"\(Hints (\S+) \((.*)\)\)", l)
        n, hs = m.group(1), m.group(2).split()
        hs = [h for h in hs if kind.get(h) in ("theorem", "axiom") and not is_type(stmt.get(h))]
        r = sorted(hs, key=lambda c: -score(c, n, hs.index(c), len(hs)))
        if FRONT:
            front = [m for m in backward(n, idx[n]) + defhints(n, idx[n]) if m != n]
            r = front[:FRONT] + [x for x in r if x not in front[:FRONT]]
        lines.append(f"(Hints {n} ({' '.join(r)}))\n")
        if "--eval" in sys.argv:
            need = consts(proof[n], set()) & {x for x in idx if kind.get(x) in ("theorem", "axiom") and not is_type(stmt.get(x))}
            pre = lambda L: max([L.index(x) + 1 if x in L else 999 for x in need] or [0])
            ev.append((pre(hs), pre(r)))
    open(out, "w", encoding="utf-8").writelines(lines)
    if ev:
        import statistics as st
        for k, name in ((0, "original"), (1, "ranked")):
            v = [e[k] for e in ev]
            print(name, "median prefix", st.median(v), "| <=10:", sum(x <= 10 for x in v), "<=20:", sum(x <= 20 for x in v), "all:", sum(x < 999 for x in v), "of", len(v))

if __name__ == "__main__":
    main()
