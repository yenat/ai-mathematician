"""Run the same theorems with the backward chainer on PeTTa and on CeTTa,
and compare results and time.

    python3 compare_runtimes.py [--from 30] [--to 80]

Uses run.py (one process at a time, 1000 goals per theorem, depth <= 4).
Paths to the runtimes: environment variables PETTA (PeTTa's run.sh) and
CETTA (the cetta binary); see PETTA_VS_CETTA.md.
"""
import argparse
import json
import os
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))


def run(runtime, lo, hi):
    out = os.path.join(HERE, "results", f"compare_{runtime}.jsonl")
    t0 = time.time()
    subprocess.run([sys.executable, os.path.join(HERE, "run.py"), "--runtime", runtime,
                    "--from", str(lo), "--to", str(hi), "--chunk", "1000", "--out", out],
                   check=True, stdout=subprocess.DEVNULL)
    secs = time.time() - t0
    rows = {}
    for line in open(out, encoding="utf-8"):
        r = json.loads(line)
        rows[r["name"]] = r
    return rows, secs


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--from", dest="lo", type=int, default=30)
    ap.add_argument("--to", dest="hi", type=int, default=80)
    a = ap.parse_args()
    res = {}
    for rt in ("petta", "cetta"):
        print(f"running on {rt} ...", flush=True)
        res[rt] = run(rt, a.lo, a.hi)
    (p, tp), (c, tc) = res["petta"], res["cetta"]
    key = lambda r: (r["status"], r.get("goals"), " ".join(r.get("proof", "").split()))
    same = [n for n in p if n in c and key(p[n]) == key(c[n])]
    print(f"\ntheorems {a.lo}-{a.hi}: {len(p)} run")
    print(f"proved:  PeTTa {sum(r['status'] == 'proved' for r in p.values())}, "
          f"CeTTa {sum(r['status'] == 'proved' for r in c.values())}")
    print(f"identical status, goal count and proof term: {len(same)}/{len(p)}")
    for n in p:
        if n not in same:
            print("  differs:", n, key(p[n])[:2], key(c.get(n, {"status": "missing"}))[:2])
    print(f"time (one process, library load included): PeTTa {tp:.1f} s, CeTTa {tc:.1f} s"
          f"  -> PeTTa {tc / tp:.1f}x faster")


if __name__ == "__main__":
    main()
