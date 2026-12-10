"""Prove one library theorem with the backward chainer and show how.

    python3 demo.py NAME [plain|hints|cases|all]
    python3 demo.py --random [plain|hints|cases|all]

Settings (as in the library runs, README.md):
    plain   no hints, depth 4, 1000 goals                          (v4)
    hints   30 automatic hint lemmas, no case split, 1000 goals    (v5)
    cases   hints + case split at the top goal, 3000 goals         (v6)
    all     the three in turn (default)

Prints the statement, then per setting: result, depth, goals used, seconds,
and the proof as steps (intro / apply), then the raw MeTTa term.  Runs
run.py (PeTTa) under a memory cap; one theorem takes seconds to a minute.
"""
import json
import os
import random
import re
import resource
import subprocess
import sys
import tempfile
import time

from convert import parse, show

HERE = os.path.dirname(os.path.abspath(__file__))
HINTS = ",".join(f"results/hints_auto_part{k}.metta" for k in range(3))
SETTINGS = {
    "plain": ("no hints", []),
    "hints": ("30 automatic hints, no case split", ["--hints", HINTS, "--no-cases"]),
    "cases": ("hints + case split, 3000 goals", ["--hints", HINTS, "--fuel", "3000"]),
}


def library():
    """name -> (index, statement) for the theorems, from lib_*.metta."""
    order = {}
    for line in open(os.path.join(HERE, "lib_order.metta"), encoding="utf-8"):
        m = re.match(r"\(Order (\d+) (\S+) theorem\)", line)
        if m:
            order[m.group(2)] = int(m.group(1))
    out = {}
    for k in range(8):
        prev = None
        for line in open(os.path.join(HERE, f"lib_{k}.metta"), encoding="utf-8"):
            line = line.strip()
            m = re.match(r"\(= (\S+) ", line)
            if m and m.group(1) in order and prev and prev.startswith("(: "):
                e = parse(prev)[0]
                out[m.group(1)] = (order[m.group(1)], e[2])
            prev = line
    return out


def steps(t, ind=0, out=None):
    """The proof term as intro / apply steps, one per line."""
    out = [] if out is None else out
    pad = "  " * ind
    if isinstance(t, list) and t and t[0] == "λ":
        out.append(f"{pad}intro {t[1][1]} : {show(t[1][2])}")
        return steps(t[2], ind, out)
    if isinstance(t, list) and t:
        head, args = t[0], t[1:]
        if isinstance(head, list):          # ((f a) b): flatten
            while isinstance(head, list) and head and head[0] != "λ":
                args = head[1:] + args
                head = head[0]
        small = [a for a in args if not isinstance(a, list) or len(show(a)) <= 40]
        if len(small) == len(args):
            out.append(f"{pad}apply {show(head) if isinstance(head, list) else head} "
                       + " ".join(show(a) if isinstance(a, list) else a for a in args))
            return out
        out.append(f"{pad}apply {show(head) if isinstance(head, list) else head}")
        for a in args:
            if isinstance(a, list) and len(show(a)) > 40:
                sub = steps(a, 0, [])
                out.append(f"{pad}  · {sub[0]}")
                out.extend(f"{pad}    {s}" for s in sub[1:])
            else:
                out.append(f"{pad}  {show(a) if isinstance(a, list) else a}")
        return out
    out.append(f"{pad}exact {t}")
    return out


def cap():
    lim = 3_500_000 * 1024
    resource.setrlimit(resource.RLIMIT_AS, (lim, lim))


def run(name, setting):
    label, flags = SETTINGS[setting]
    fd, out = tempfile.mkstemp(suffix=".jsonl")
    os.close(fd)
    t0 = time.time()
    subprocess.run([sys.executable, "run.py", "--names", name, "--out", out, "--cap", "120"] + flags,
                   cwd=HERE, capture_output=True, text=True, preexec_fn=cap)
    secs = time.time() - t0
    rows = [json.loads(l) for l in open(out, encoding="utf-8")]
    os.remove(out)
    print(f"\n--- {setting}: {label}")
    if not rows:
        print("  no result")
        return
    r = rows[0]
    why = {"failed": "no proof up to depth 4", "fuel": "budget of goals used up",
           "cap": "stopped by the time limit", "crash": "crashed"}
    print(f"  {r['status'].upper()}  depth {r.get('depth', '-')}  goals {r.get('goals', '-')}  "
          f"{secs:.0f} s" + ("" if r["status"] == "proved" else f"  ({why.get(r['status'], '')})"))
    if r["status"] == "proved":
        print("  proof, step by step:")
        for s in steps(parse(r["proof"])[0]):
            print("    " + s)
        print("  MeTTa term:\n    " + r["proof"])


def main():
    args = sys.argv[1:]
    lib = library()
    if not args or args[0] in ("-h", "--help"):
        print(__doc__)
        return
    name = random.choice(sorted(lib)) if args[0] == "--random" else args[0]
    if name not in lib:
        sys.exit(f"no theorem {name} in the library")
    which = args[1] if len(args) > 1 else "all"
    i, T = lib[name]
    print(f"theorem {name} (#{i})\n  {show(T)}")
    for s in (SETTINGS if which == "all" else [which]):
        run(name, s)


if __name__ == "__main__":
    main()
