"""Fill the holes of transfer + repair candidates with the backward chainer,
then write the completed proofs for the kernel (check.py).

    python3 holes.py results/repair.jsonl --out results/filled.jsonl [--fuel 1000] [--hints FILE]

Each hole is a statement (a lemma of the source proof, renamed); it is proved
with the library before the target, without hints or with the target's hint
list.  A candidate whose holes are all proved becomes a closed proof term.
One PeTTa process per batch, memory capped (ulimit) and time-limited.
"""
import argparse, json, os, re, signal, subprocess

HERE = os.path.dirname(os.path.abspath(__file__))
BC = os.path.abspath(os.path.join(HERE, "..", "bc"))
PETTA = os.path.expanduser(os.environ.get("PETTA", "~/petta-work/PeTTa/run.sh"))
RES = re.compile(r"^\(HoleResult (\S+) (proved|failed|fuel) (\d+) (\d+) (.*)\)$", re.M)


def run(calls, hints, limit):
    text = open(os.path.join(BC, "prove.metta"), encoding="utf-8").read()
    if hints:
        text = text.replace('!(import! &lib "lib_order.metta")\n',
                            '!(import! &lib "lib_order.metta")\n!(import! &lib "%s")\n' % hints)
    prog = os.path.join(BC, "_holes_%d.metta" % os.getpid())
    with open(prog, "w", encoding="utf-8") as f:
        f.write(text + "\n" + "\n".join("!(println! %s)" % c for c in calls) + "\n")
    env = dict(os.environ, PETTA_STACK_LIMIT="2g", PETTA_TABLE_LIMIT="1g")
    log = prog + ".out"
    try:
        with open(log, "w") as fo:
            p = subprocess.Popen(["bash", "-c", 'ulimit -v 3500000; exec sh "$0" "$1" --silent', PETTA, prog],
                                 stdout=fo, stderr=subprocess.DEVNULL, cwd=BC, env=env, start_new_session=True)
            try:
                p.wait(timeout=limit)
            except subprocess.TimeoutExpired:
                os.killpg(p.pid, signal.SIGKILL)
                p.wait()
        out = open(log, encoding="utf-8", errors="replace").read()
    finally:
        for x in (prog, log):
            if os.path.exists(x):
                os.remove(x)
    return {m[1]: (m[2], m[5]) for m in RES.finditer(out)}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cands")
    ap.add_argument("--out", default=os.path.join(HERE, "results", "filled.jsonl"))
    ap.add_argument("--fuel", type=int, default=1000)
    ap.add_argument("--depth", type=int, default=4)
    ap.add_argument("--hints", default="", help="hint file relative to ../bc, e.g. ../analogy/results/hints_graph.metta")
    ap.add_argument("--batch", type=int, default=12)
    ap.add_argument("--limit", type=int, default=240, help="seconds per batch")
    ap.add_argument("--skip", default="", help="jsonl files whose kernel-accepted names to skip")
    a = ap.parse_args()
    rows = [json.loads(l) for l in open(a.cands) if json.loads(l)["holes"]]
    skip = set()
    for f in filter(None, a.skip.split(",")):
        skip |= {json.loads(l)["name"] for l in open(f) if json.loads(l).get("kernel") == "ok"}
    rows = [r for r in rows if r["name"] not in skip]
    # one call per distinct (target index, statement)
    jobs = {}
    for r in rows:
        for k, st in r["holes"]:
            jobs.setdefault((r["index"], st), ("h%d" % len(jobs), r["name"]))
    print(len(rows), "candidates,", len(jobs), "distinct holes", flush=True)
    found = {}
    items = list(jobs.items())
    for b in range(0, len(items), a.batch):
        part = items[b:b + a.batch]
        call = "prove-stmt-hinted" if a.hints else "prove-stmt"
        calls = []
        for (i, st), (tag, name) in part:
            extra = " %s" % name if a.hints else ""
            calls.append("(%s %s %d %s %d %d%s)" % (call, tag, i, st, a.depth, a.fuel, extra))
        res = run(calls, a.hints, a.limit)
        for (i, st), (tag, name) in part:
            if tag in res and res[tag][0] == "proved":
                found[(i, st)] = res[tag][1]
        print("holes tried", min(b + a.batch, len(items)), "of", len(items), "| proved", len(found), flush=True)
    out = []
    for r in rows:
        if all((r["index"], st) in found for k, st in r["holes"]):
            p = r["proof"]
            for k, st in r["holes"]:
                p = p.replace("(HOLE %d)" % k, found[(r["index"], st)])
            out.append(dict(r, proof=p, filled=True))
    with open(a.out, "w", encoding="utf-8") as f:
        f.writelines(json.dumps(r, ensure_ascii=False) + "\n" for r in out)
    print(len(out), "candidates completed for", len({r["name"] for r in out}), "theorems ->", a.out)


if __name__ == "__main__":
    main()
