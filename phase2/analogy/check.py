"""Kernel-check transfer candidates with the MeTTa kernel (../bc/verify.py's
program, on PeTTa), several candidates per theorem allowed.

    python3 check.py results/transfer.jsonl [--chunk 25] [--limit 120]

Candidates run in chunks, one PeTTa process per chunk; verdicts are matched by
position.  A chunk that passes --limit seconds marks the candidate it was on
"timeout" and the rest of the chunk runs again.  Adds "kernel" to every row.
"""
import json, os, signal, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
BC = os.path.abspath(os.path.join(HERE, "..", "bc"))
sys.path.insert(0, BC)
import verify                       # noqa: E402  (HEAD_PETTA, PROGRAM, PETTA)
from convert import parse, show, to_old   # noqa: E402


def run_chunk(rows, limit):
    """Verdicts for rows (sorted by index), in order; shorter if cut off."""
    tag = "%d_%d" % (os.getpid(), int(time.time() * 1000))
    inp = os.path.join(BC, "_xfer_in_%s.metta" % tag)
    prog = os.path.join(BC, "_xfer_%s.metta" % tag)
    checks = " ".join(show(["Check", str(r["index"]), r["name"], to_old(parse(r["proof"])[0])]) for r in rows)
    open(inp, "w", encoding="utf-8").write(f"(Checks ({checks}))\n")
    open(prog, "w", encoding="utf-8").write(verify.HEAD_PETTA + verify.PROGRAM.replace("{input}", inp))
    env = dict(os.environ, PETTA_STACK_LIMIT="2g", PETTA_TABLE_LIMIT="1g")
    out = []
    # own process group, so a time-out kills PeTTa (swipl) and not only sh
    log = prog + ".out"
    try:
        with open(log, "w") as fo:
            p = subprocess.Popen(["sh", verify.PETTA, prog, "--silent"], stdout=fo,
                                 stderr=subprocess.DEVNULL, cwd=BC, env=env, start_new_session=True)
            try:
                p.wait(timeout=limit)
            except subprocess.TimeoutExpired:
                os.killpg(p.pid, signal.SIGKILL)
                p.wait()
        text = open(log, encoding="utf-8", errors="replace").read()
    finally:
        if os.path.exists(log):
            os.remove(log)
        for p in (inp, prog):
            if os.path.exists(p):
                os.remove(p)
    for line in text.splitlines():
        if line.startswith("(Verdict "):
            out.append(line[len("(Verdict "):-1].split(" ", 1)[1])
    return out


PROGRAM_T = """
(= (verdict-t $T0 $proof)
   (let* (($T (mk:db $T0 0))
          ($u (mk:infer () (mk:db $proof 0))))
     (if (mk:bad? $u) $u (if (mk:conv $u $T) ok (Bad (proves something else))))))

(= (run-t $cases $at)
   (if (== $cases ()) done
     (let* (((CheckT $i $n $T $proof) (car-atom $cases))
            ($l (load $at $i))
            ($v (verdict-t $T $proof))
            ($p (println! (Verdict $n $v))))
       (run-t (cdr-atom $cases) $i))))

!(match &self (ChecksT $cs) (run-t $cs 0))
"""


def run_chunk_t(items, limit):
    """items: (index, tag, stmt, proof) strings, sorted by index.  Verdicts in order."""
    tag = "%d_%d" % (os.getpid(), int(time.time() * 1000))
    inp = os.path.join(BC, "_xfert_in_%s.metta" % tag)
    prog = os.path.join(BC, "_xfert_%s.metta" % tag)
    checks = " ".join(show(["CheckT", str(i), n, to_old(parse(T)[0]), to_old(parse(p)[0])])
                      for i, n, T, p in items)
    open(inp, "w", encoding="utf-8").write(f"(ChecksT ({checks}))\n")
    body = verify.PROGRAM.replace("{input}", inp).replace("!(match &self (Checks $cs) (run $cs 0))", "")
    open(prog, "w", encoding="utf-8").write(verify.HEAD_PETTA + body + PROGRAM_T)
    env = dict(os.environ, PETTA_STACK_LIMIT="2g", PETTA_TABLE_LIMIT="1g")
    log = prog + ".out"
    try:
        with open(log, "w") as fo:
            p = subprocess.Popen(["sh", verify.PETTA, prog, "--silent"], stdout=fo,
                                 stderr=subprocess.DEVNULL, cwd=BC, env=env, start_new_session=True)
            try:
                p.wait(timeout=limit)
            except subprocess.TimeoutExpired:
                os.killpg(p.pid, signal.SIGKILL)
                p.wait()
        text = open(log, encoding="utf-8", errors="replace").read()
    finally:
        for f in (log, inp, prog):
            if os.path.exists(f):
                os.remove(f)
    return [l[len("(Verdict "):-1].split(" ", 1)[1] for l in text.splitlines() if l.startswith("(Verdict ")]


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    opt = lambda k, d: int(sys.argv[sys.argv.index(k) + 1]) if k in sys.argv else d
    chunk, limit = opt("--chunk", 25), opt("--limit", 120)
    path = args[0]
    rows = [json.loads(l) for l in open(path, encoding="utf-8")]
    todo = sorted((r for r in rows if "kernel" not in r), key=lambda r: r["index"])
    while todo:
        part = todo[:chunk]
        v = run_chunk(part, limit)
        for r, x in zip(part, v):
            r["kernel"] = x
        if len(v) < len(part):          # cut off: the next one timed out
            part[len(v)]["kernel"] = "timeout"
            todo = todo[len(v) + 1:]
        else:
            todo = todo[len(part):]
        with open(path, "w", encoding="utf-8") as f:
            f.writelines(json.dumps(r, ensure_ascii=False) + "\n" for r in rows)
        print("checked", sum("kernel" in r for r in rows), "of", len(rows),
              "| theorems accepted:", len({r["name"] for r in rows if r.get("kernel") == "ok"}), flush=True)


if __name__ == "__main__":
    main()
