"""Check the chainer's proofs with the MeTTa kernel (../metta/kernel.metta).

    python3 verify.py results/bc.jsonl

Each proof is checked against the library's own statement of its theorem,
with only the library before that theorem loaded (so a proof citing the
theorem itself or a later one is rejected).  Adds "kernel": "ok" or the
kernel's reason to every proved row, in place.
"""
import json
import os
import subprocess
import sys

from convert import parse, show, to_old

HERE = os.path.dirname(os.path.abspath(__file__))
CETTA = os.path.expanduser(os.environ.get("CETTA", "~/cetta-demo/cetta2/cetta"))
KERNEL = os.path.abspath(os.path.join(HERE, "..", "metta", "kernel.metta"))
MEGLIB = os.path.abspath(os.path.join(HERE, "..", "metta", "meglib.metta"))

PROGRAM = f"""
!(import! &self "{KERNEL}")
!(import! &lib "{MEGLIB}")
!(import! &self "{{input}}")

;; Load the library records from $from up to (not including) $to, unchecked:
;; check.metta has checked them all.
(= (load $from $to)
   (if (>= $from $to) done
     (let $r (case (collapse (match &lib (MkIndexed $from $rec) $rec))
               ((($rec) (load-rec $from $rec)) ($o skip)))
       (load (+ $from 1) $to))))

(= (load-rec $i $rec)
   (case $rec
     (((MkAxiom $n $T) (let $t (mk:db $T 0) (add-atom &kb (Ty $n $t))))
      ((MkDefinition $n $V $T)
       (let* (($t (mk:db $T 0)) ($v (mk:db $V 0)) ($a (add-atom &kb (Ty $n $t))))
         (add-atom &kb (Df $n $v $i))))
      ((MkTheorem $n $Pf $T) (let $t (mk:db $T 0) (add-atom &kb (Ty $n $t)))))))

(= (statement $n) (match &lib (MkIndexed $i (MkTheorem $n $P $T)) $T))

(= (verdict $n $proof)
   (let* (($T (mk:db (statement $n) 0))
          ($u (mk:infer () (mk:db $proof 0))))
     (if (mk:bad? $u) $u (if (mk:conv $u $T) ok (Bad (proves something else))))))

(= (run $cases $at)
   (if (== $cases ()) done
     (let* (((Check $i $n $proof) (car-atom $cases))
            ($l (load $at $i))
            ($v (verdict $n $proof))
            ($p (println! (Verdict $n $v))))
       (run (cdr-atom $cases) $i))))

!(match &self (Checks $cs) (run $cs 0))
"""


def main():
    path = sys.argv[1]
    rows = [json.loads(l) for l in open(path, encoding="utf-8")]
    for r in rows:  # older rows have "proved", newer "status"
        r.setdefault("proved", r.get("status") == "proved")
    proved = sorted((r for r in rows if r["proved"]), key=lambda r: r["index"])
    if not proved:
        return print("no proofs")
    inp = os.path.join(HERE, "_verify_input.metta")
    checks = " ".join(show(["Check", str(r["index"]), r["name"], to_old(parse(r["proof"])[0])])
                      for r in proved)
    with open(inp, "w", encoding="utf-8") as f:
        f.write(f"(Checks ({checks}))\n")
    prog = os.path.join(HERE, "_verify.metta")
    with open(prog, "w", encoding="utf-8") as f:
        f.write(PROGRAM.replace("{input}", inp))
    r = subprocess.run([CETTA, "--lang", "petta@1.0.6", prog], capture_output=True, text=True, timeout=1800)
    os.remove(prog)
    os.remove(inp)
    verdicts = {}
    for line in r.stdout.splitlines():
        if line.startswith("(Verdict "):
            name, v = line[len("(Verdict "):-1].split(" ", 1)
            verdicts[name] = v
    for row in rows:
        if row["proved"]:
            row["kernel"] = verdicts.get(row["name"], "not checked")
    with open(path, "w", encoding="utf-8") as f:
        f.writelines(json.dumps(row) + "\n" for row in rows)
    ok = sum(1 for v in verdicts.values() if v == "ok")
    print(f"kernel accepts {ok}/{len(proved)}")
    for row in rows:
        if row["proved"] and row["kernel"] != "ok":
            print("  not accepted:", row["name"], row["kernel"][:200])
    if r.returncode:
        print(r.stderr[-2000:])


if __name__ == "__main__":
    main()
