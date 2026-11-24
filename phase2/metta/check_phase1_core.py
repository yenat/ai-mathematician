"""Run check_phase1_core.metta on every exported proof (phase1_core/*.metta).

One CeTTa process per proof, --jobs at a time (each loads the library, so a
crash or a time-out affects one proof only). Resumable; results in
results/phase1_core_check.jsonl as {"goal", "result", "secs"}.

    python3 check_phase1_core.py [--jobs 4] [--timeout 900] [--only goal,goal] [--redo]
"""
import argparse
import json
import re
import os
import subprocess
import time
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
CETTA = os.path.expanduser("~/cetta-demo/cetta2/cetta")
OUT = os.path.join(HERE, "results", "phase1_core_check.jsonl")
MEM = 3


def check(goal, timeout):
    t0 = time.time()
    try:
        # at most --memory GB each: one proof that needs more fails alone
        p = subprocess.run(["systemd-run", "--user", "--scope", "-q", "-p", f"MemoryMax={MEM}G",
                            "-p", "MemorySwapMax=0",
                            "timeout", "-s", "KILL", str(timeout),
                            CETTA, "--lang", "petta@1.0.6", "check_phase1_core.metta", goal],
                           cwd=HERE, capture_output=True, text=True, timeout=timeout + 60)
        if time.time() - t0 >= timeout - 1:   # killed by `timeout` (same exit code as out of memory)
            return {"goal": goal, "result": f"timeout ({timeout}s)", "assumed": [], "secs": round(time.time() - t0, 1)}
        lines = [l for l in p.stdout.splitlines() if l.startswith("(P1CORE")]
        if lines:
            res = lines[-1]
            m = re.search(r"\(assumed-definitions \((.*?)\)\)\)\s*$", res)
            assumed = m.group(1).split() if m else []
            res = "Accepted" if f'"{goal}" Accepted ' in res else res[:400]
            return {"goal": goal, "result": res, "assumed": assumed, "secs": round(time.time() - t0, 1)}
        elif p.returncode in (-9, 137) or "oom" in p.stderr.lower():
            res = f"out of memory ({MEM} GB)"
        elif "SIGSEGV" in p.stdout + p.stderr:
            res = "crash (CeTTa SIGSEGV)"
        else:
            res = "no result: " + (p.stdout + p.stderr)[-200:]
    except subprocess.TimeoutExpired:
        res = f"timeout ({timeout}s)"
    return {"goal": goal, "result": res, "assumed": [], "secs": round(time.time() - t0, 1)}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--jobs", type=int, default=4)
    ap.add_argument("--timeout", type=int, default=900)
    ap.add_argument("--only", default="")
    ap.add_argument("--redo", action="store_true")
    ap.add_argument("--memory", type=int, default=3, help="GB per check")
    a = ap.parse_args()
    global MEM
    MEM = a.memory
    goals = sorted(f[:-6] for f in os.listdir(os.path.join(HERE, "phase1_core")) if f.endswith(".metta"))
    if a.only:
        goals = [g for g in goals if g in set(a.only.split(","))]
    done = set()
    if os.path.exists(OUT) and not a.redo:
        done = {json.loads(l)["goal"] for l in open(OUT)}
    todo = [g for g in goals if g not in done]
    with ThreadPoolExecutor(a.jobs) as ex, open(OUT, "a") as f:
        for row in ex.map(lambda g: check(g, a.timeout), todo):
            f.write(json.dumps(row) + "\n")
            f.flush()
            print(f"{row['goal']}: {row['result'][:120]} ({row['secs']}s)", flush=True)
    rows = {}
    for l in open(OUT):
        r = json.loads(l)
        rows[r["goal"]] = r
    ok = sum(r["result"] == "Accepted" for r in rows.values())
    print(f"ACCEPTED {ok} of {len(rows)}")


if __name__ == "__main__":
    main()
