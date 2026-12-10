"""MeTTa proofs next to their Lean translations, with both checkers' verdicts.

    python3 metta_vs_lean.py PROOFS.jsonl OUT_PREFIX [--lean-results R.jsonl] [--check A B]

Uses the benchmark repo (FPBENCH_DIR, default ~/formal-proof-bench) for the
MeTTa->Lean translator (tools/mlean.py) and the Lean checker; set
FPBENCH_LEAN_LIB as for the benchmark.

PROOFS.jsonl: the MeTTa prover's proved theorems (name, proof as an
s-expression, "kernel" = the MeTTa kernel's verdict, "config"/"from" = which
run found it), e.g. ai-mathematician/phase2/analogy/results/all_proved.jsonl.

Each proof is translated to a Lean term (tools/mlean.py).  The Lean verdict is
taken from --lean-results (an earlier run of this script) or, with --check A B,
measured now for rows A..B by the benchmark's own checker (fpbench.lean_check,
the proof given as `exact <term>`).  Writes OUT_PREFIX.jsonl (one row per
theorem) and OUT_PREFIX.md (readable, theorem by theorem).
"""
import argparse
import json
import os
import re
import sys

FPBENCH = os.environ.get("FPBENCH_DIR", os.path.expanduser("~/formal-proof-bench"))
sys.path.insert(0, FPBENCH)
sys.path.insert(0, os.path.join(FPBENCH, "tools"))
from fpbench import lean_check, library  # noqa: E402
from mlean import to_lean  # noqa: E402


def sexp(s):
    toks = re.findall(r"\(|\)|[^\s()]+", s)
    pos = 0

    def go():
        nonlocal pos
        t = toks[pos]
        pos += 1
        if t != "(":
            return t
        out = []
        while toks[pos] != ")":
            out.append(go())
        pos += 1
        return out
    return go()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("proofs")
    ap.add_argument("out")
    ap.add_argument("--lean-results")
    ap.add_argument("--check", nargs=2, type=int, metavar=("A", "B"))
    a = ap.parse_args()

    decls = {d.name: d for d in library.load()}
    names = set(decls)
    rows = [json.loads(l) for l in open(a.proofs, encoding="utf-8")]
    old = {}
    if a.lean_results:
        for l in open(a.lean_results, encoding="utf-8"):
            r = json.loads(l)
            old[r["name"]] = r
    lo, hi = a.check if a.check else (0, -1)

    out = []
    for i, r in enumerate(rows):
        d = decls[r["name"]]
        try:
            term = to_lean(sexp(r["proof"]), names)
        except Exception as e:  # noqa: BLE001
            term, lean = None, {"ok": False, "reason": "translate: " + str(e)[:80]}
        else:
            if lo <= i < hi:
                v = lean_check.check(d.header, f"exact {term}", d.index)
                lean = {"ok": v.ok, "reason": v.reason, "secs": round(v.seconds, 1)}
                print(d.name, "lean", v.ok, flush=True)
            elif r["name"] in old:
                o = old[r["name"]]
                lean = {"ok": o["ok"], "reason": o["reason"], "secs": o.get("secs")}
            else:
                lean = {"ok": None, "reason": "not checked"}
        out.append({
            "name": d.name, "index": d.index,
            "found_by": r.get("config") or r.get("from"),
            "statement_lean": d.header,
            "proof_metta": r["proof"], "metta_kernel": r.get("kernel"),
            "proof_lean": term, "lean_ok": lean["ok"], "lean_reason": lean["reason"],
            "lean_secs": lean.get("secs"),
        })

    with open(a.out + ".jsonl", "w", encoding="utf-8") as f:
        for o in out:
            f.write(json.dumps(o, ensure_ascii=False) + "\n")

    n = len(out)
    mk = sum(o["metta_kernel"] == "ok" for o in out)
    lk = sum(o["lean_ok"] is True for o in out)
    both = sum(o["metta_kernel"] == "ok" and o["lean_ok"] is True for o in out)
    with open(a.out + ".md", "w", encoding="utf-8") as f:
        f.write("# MeTTa proofs and their Lean translations\n\n")
        f.write(f"{n} theorems proved by the MeTTa prover. "
                f"MeTTa kernel accepts {mk}/{n}; Lean accepts {lk}/{n}; both {both}/{n}.\n\n")
        for o in out:
            f.write(f"## {o['name']} (#{o['index']})\n\n")
            f.write(f"Found by: {o['found_by']}. MeTTa kernel: **{o['metta_kernel']}**. "
                    f"Lean: **{'ok' if o['lean_ok'] else o['lean_reason']}**.\n\n")
            f.write(f"Statement (Lean):\n```lean\n{o['statement_lean']}\n```\n")
            f.write(f"Proof (MeTTa):\n```\n{o['proof_metta']}\n```\n")
            f.write(f"Proof (Lean):\n```lean\nexact {o['proof_lean']}\n```\n\n")
    print(f"{n} rows; MeTTa kernel ok {mk}; Lean ok {lk}; both {both} -> {a.out}.jsonl, {a.out}.md")


if __name__ == "__main__":
    main()
