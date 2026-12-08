"""Run prove.metta on library theorems, a chunk of theorems per process.

    python3 run.py [--from I] [--to J] [--depth D] [--fuel F] [--chunk N] [--jobs N]
                   [--runtime petta|cetta] [--out FILE]

Runs on PeTTa (~/petta-work/PeTTa, SWI-Prolog >= 9.3) by default, or on CeTTa;
both give the same results.  One process at a time by default (--jobs).

Each theorem gets a budget of F goals (fuel), so results do not depend on
machine speed; the library is loaded once per chunk.  A process that crashes
or passes the safety limit (--cap seconds per theorem) costs only the
theorem it was on: the rest of its chunk is run again in a new process.

Writes one JSON line per theorem: name, index, status (proved, failed:
depth bound, fuel: budget used up, crash, cap), depth, goals, proof.
"""
import argparse
import concurrent.futures as cf
import json
import os
import re
import resource
import subprocess
import time

HERE = os.path.dirname(os.path.abspath(__file__))
# Override with the CETTA and PETTA environment variables.
CETTA = os.path.expanduser(os.environ.get("CETTA", "~/cetta-demo/cetta2/cetta"))
PETTA = os.path.expanduser(os.environ.get("PETTA", "~/petta-work/PeTTa/run.sh"))
# PeTTa (SWI-Prolog) stacks; CeTTa gets an address-space limit instead
PETTA_ENV = dict(os.environ, PETTA_STACK_LIMIT="2g", PETTA_TABLE_LIMIT="1g")
RESULT = re.compile(r"^\(Result (\S+) (proved|failed|fuel) (\d+) (\d+) (.*)\)$", re.M)


def theorems():
    out = []
    for line in open(os.path.join(HERE, "lib_order.metta"), encoding="utf-8"):
        m = re.match(r"\(Order (\d+) (\S+) theorem\)", line)
        if m:
            out.append((int(m.group(1)), m.group(2)))
    return out


def limit_memory():
    gb = 2 << 30
    resource.setrlimit(resource.RLIMIT_AS, (gb, gb))


def run_chunk(todo, a, tag):
    """Prove todo [(index, name)]; returns rows in the same order."""
    with open(os.path.join(HERE, "prove.metta"), encoding="utf-8") as f:
        text = f.read()
    if a.hints:  # (Hints name (...)) lists, imported into &lib next to the library
        imports = "".join(f'!(import! &lib "{h}")\n' for h in a.hints.split(","))
        text = text.replace('!(import! &lib "lib_order.metta")\n',
                            '!(import! &lib "lib_order.metta")\n' + imports)
    if a.rewrite:
        text = text.replace("!(bc:load &lib)\n", "!(bc:load &lib)\n!(add-atom &kb (Rewrite))\n")
    if a.no_cases:
        text = text.replace("!(bc:load &lib)\n", "!(bc:load &lib)\n!(add-atom &kb (NoCases))\n")
    rows = []
    while todo:
        prog = os.path.join(HERE, "_run_%s.metta" % tag)
        names = " ".join(n for _, n in todo)
        with open(prog, "w", encoding="utf-8") as f:
            if a.widen:
                f.write(text + f"\n!(prove-all-widen ({names}) {a.depth} {a.fuel} ({a.widen.replace(',', ' ')}))\n")
            else:
                call = "prove-all-hinted" if a.hints else "prove-all"
                f.write(text + f"\n!({call} ({names}) {a.depth} {a.fuel})\n")
        t0 = time.time()
        stop = None
        try:
            if a.runtime == "petta":
                cmd, extra = ["sh", PETTA, prog, "--silent"], {"env": PETTA_ENV}
            else:
                cmd, extra = [CETTA, "--lang", "petta@1.0.6", prog], {"preexec_fn": limit_memory}
            r = subprocess.run(cmd, cwd=HERE, capture_output=True, text=True,
                               timeout=a.cap * len(todo), **extra)
            out = r.stdout
            if r.returncode:
                stop = "crash"
        except subprocess.TimeoutExpired as e:
            out = e.stdout.decode() if isinstance(e.stdout, bytes) else (e.stdout or "")
            stop = "cap"
        finally:
            os.remove(prog)
        found = {m.group(1): m for m in RESULT.finditer(out)}
        secs = round(time.time() - t0, 1)
        done = 0
        for i, n in todo:
            m = found.get(n)
            if not m:
                break
            row = {"name": n, "index": i, "status": m.group(2), "depth": int(m.group(3)),
                   "goals": int(m.group(4)), "chunk_secs": secs}
            if m.group(2) == "proved":
                row["proof"] = m.group(5)
            rows.append(row)
            done += 1
        todo = todo[done:]
        if todo:  # the process stopped on todo[0]
            i, n = todo[0]
            rows.append({"name": n, "index": i, "status": stop or "no result", "chunk_secs": secs})
            todo = todo[1:]
    return rows


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--from", dest="lo", type=int, default=0)
    ap.add_argument("--to", dest="hi", type=int, default=10**9)
    ap.add_argument("--no-cases", action="store_true", help="hints without the case split (v5)")
    ap.add_argument("--names", default="", help="comma-separated theorem names (instead of --from/--to)")
    ap.add_argument("--rewrite", action="store_true", help="rewrite with eq lemmas (use with hints)")
    ap.add_argument("--widen", default="", help="hint prefix sizes tried in turn, e.g. 8,16,0 (0 = all)")
    ap.add_argument("--depth", type=int, default=4)
    ap.add_argument("--fuel", type=int, default=1000)
    ap.add_argument("--chunk", type=int, default=25)
    ap.add_argument("--jobs", type=int, default=1)
    ap.add_argument("--runtime", choices=("petta", "cetta"), default="petta")
    ap.add_argument("--hints", default="", help="comma-separated hint files, e.g. "
                    "results/hints_auto_part0.metta,results/hints_auto_part1.metta")
    ap.add_argument("--cap", type=int, default=300, help="safety limit, seconds per theorem")
    ap.add_argument("--out", default=os.path.join(HERE, "results", "bc.jsonl"))
    a = ap.parse_args()
    only = set(a.names.split(",")) if a.names else None
    todo = [(i, n) for i, n in theorems()
            if (n in only if only else a.lo <= i <= a.hi)]
    chunks = [todo[k:k + a.chunk] for k in range(0, len(todo), a.chunk)]
    os.makedirs(os.path.dirname(a.out), exist_ok=True)
    won = total = 0
    with open(a.out, "w", encoding="utf-8") as f, cf.ThreadPoolExecutor(a.jobs) as ex:
        futs = [ex.submit(run_chunk, c, a, "%d_%d" % (os.getpid(), k)) for k, c in enumerate(chunks)]
        for fut in futs:
            for row in fut.result():
                total += 1
                won += row["status"] == "proved"
                f.write(json.dumps(row) + "\n")
                f.flush()
                print(row["index"], row["name"], row["status"], row.get("depth", ""), row.get("goals", ""), flush=True)
    print(f"proved {won}/{total}")


if __name__ == "__main__":
    main()
