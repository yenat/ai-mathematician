"""Write the library in the typed-arrow format for the backward chainer.

    Lean                         MeTTa
    axiom set : Type             (: set meg_Type)
    def mgProp : T := B          (: B T)       (= mgProp B)
    theorem andI : T := P        (: P T)       (= andI P)

Terms:  A -> B         (-> A B)
        forall x : T, B  (∀ (: _bd T) B)
        fun x : T => b   (λ (: _bd T) b)
Bound variables keep the export's names: the variable bound at binder depth
d (counting ->, ∀ and λ) is _bd.

Input is ../metta/meglib.metta (one MkIndexed record per Lean declaration,
checked against Lean by #metta_roundtrip).  The conversion is undone and the
result compared with the input, record by record, before anything is written.

Outputs, in library order:
    lib_0.metta .. lib_7.metta
                     the library, two atoms per definition or theorem, in 8
                     parts of about 1 MB (PeTTa parses a file in one piece and
                     runs out of stack on the whole 8.6 MB)
    lib_order.metta  (Order i name kind): the position of each declaration,
                     so a theorem is searched with only the ones before it
    goals.metta      (Goal name index type) for the test goals

    python3 convert.py
"""
import os
import sys

PARTS = 8  # prove.metta and test_bc.metta import lib_0 .. lib_7

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "..", "metta", "meglib.metta")
SRC_GOALS = os.path.join(HERE, "..", "metta", "goals.metta")


def parse(text):
    """All s-expressions in text, as nested lists of strings."""
    out, stack, tok = [], [[]], ""
    for ch in text + " ":
        if ch in "() \n\t":
            if tok:
                stack[-1].append(tok)
                tok = ""
            if ch == "(":
                stack.append([])
            elif ch == ")":
                e = stack.pop()
                stack[-1].append(e)
        else:
            tok += ch
    return stack[0]


def show(e):
    return e if isinstance(e, str) else "(" + " ".join(show(x) for x in e) + ")"


def strip_comments(text):
    return "\n".join(l for l in text.splitlines() if not l.lstrip().startswith(";"))


def to_new(e):
    if isinstance(e, str):
        return e
    if len(e) == 3 and e[0] == "→":
        return ["->", to_new(e[1]), to_new(e[2])]
    if len(e) == 3 and e[0] in ("λ", "∀") and isinstance(e[1], list) and len(e[1]) == 2:
        return [e[0], [":", e[1][0], to_new(e[1][1])], to_new(e[2])]
    return [to_new(x) for x in e]


def to_old(e):
    if isinstance(e, str):
        return e
    if len(e) == 3 and e[0] == "->":
        return ["→", to_old(e[1]), to_old(e[2])]
    if len(e) == 3 and e[0] in ("λ", "∀") and isinstance(e[1], list) and e[1][0] == ":":
        return [e[0], [e[1][1], to_old(e[1][2])], to_old(e[2])]
    return [to_old(x) for x in e]


def main():
    records = parse(strip_comments(open(SRC, encoding="utf-8").read()))
    lib, order, seen = [], [], {}
    for rec in records:
        assert rec[0] == "MkIndexed", show(rec)[:80]
        i, (kind, name, *rest) = rec[1], rec[2]
        if kind == "MkAxiom":
            (T,) = rest
            lib.append(show([":", name, to_new(T)]))
            back = ["MkIndexed", i, ["MkAxiom", name, to_old(to_new(T))]]
            k = "axiom"
        else:
            body, T = rest
            nb, nT = to_new(body), to_new(T)
            key = show(nb)
            if key in seen:  # (: B T) would not say whose body B is
                sys.exit(f"{name} and {seen[key]} have the same body")
            seen[key] = name
            lib.append(show([":", nb, nT]))
            lib.append(show(["=", name, nb]))
            back = ["MkIndexed", i, [kind, name, to_old(nb), to_old(nT)]]
            k = "definition" if kind == "MkDefinition" else "theorem"
        if back != rec:
            sys.exit(f"round trip differs at {name}")
        order.append(f"(Order {i} {name} {k})")
    axioms = {show(r[2][1]) for r in records if r[2][0] == "MkAxiom"}
    clash = axioms & set(seen)
    if clash:  # (: c T) for an axiom c and for a body that is just c
        sys.exit(f"bodies that are axiom names: {sorted(clash)}")

    goals = parse(strip_comments(open(SRC_GOALS, encoding="utf-8").read()))
    new_goals = [show(["Goal", g[1], g[2], to_new(g[3])]) for g in goals]
    assert all(["Goal", g[1], g[2], to_old(to_new(g[3]))] == g for g in goals)

    head = (";; MegLib in the typed-arrow format, written by convert.py from\n"
            ";; ../metta/meglib.metta (round trip checked).\n"
            ";;   (: name TYPE)                  axiom\n"
            ";;   (: BODY TYPE) (= name BODY)    definition or theorem\n")
    # 8 parts of about equal size; a definition's two atoms stay together
    total = sum(len(a.encode()) for a in lib)
    parts, size = [[]], 0
    for k, a in enumerate(lib):
        parts[-1].append(a)
        size += len(a.encode())
        pair_open = a.startswith("(: ") and k + 1 < len(lib) and lib[k + 1].startswith("(= ")
        if len(parts) < PARTS and size >= total * len(parts) / PARTS and not pair_open:
            parts.append([])
    for k, part in enumerate(parts):
        with open(os.path.join(HERE, f"lib_{k}.metta"), "w", encoding="utf-8") as f:
            f.write(head + f";; part {k} of {PARTS}\n" + "\n".join(part) + "\n")
    with open(os.path.join(HERE, "lib_order.metta"), "w", encoding="utf-8") as f:
        f.write(";; (Order i name kind): library order, written by convert.py\n"
                + "\n".join(order) + "\n")
    with open(os.path.join(HERE, "goals.metta"), "w", encoding="utf-8") as f:
        f.write(";; Test goals (Goal name index type), written by convert.py\n"
                + "\n".join(new_goals) + "\n")
    with open(os.path.join(HERE, "levels.metta"), "w", encoding="utf-8") as f:
        f.write(";; (Level d _bd): the name of the variable bound at depth d\n"
                + "\n".join(f"(Level {d} _b{d})" for d in range(256)) + "\n")
    kinds = [o.split()[-1].rstrip(")") for o in order]
    print(f"{len(records)} declarations ({kinds.count('axiom')} axioms, "
          f"{kinds.count('definition')} definitions, {kinds.count('theorem')} theorems): "
          f"round trip exact; {len(lib)} atoms in lib_0 .. lib_{len(parts) - 1}.metta, {len(new_goals)} goals")


if __name__ == "__main__":
    main()
