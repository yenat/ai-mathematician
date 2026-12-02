# Backward chainer: PeTTa vs CeTTa

How the chainer works, including tactics as proof-tree steps and the changes
to the order of recursion, is described in [README.md](README.md); the code
is [bc.metta](bc.metta).

The backward chainer (`bc.metta`) is a plain MeTTa program. It runs
unchanged on two MeTTa implementations:

- **PeTTa** ([repository](https://github.com/patham9/PeTTa)) translates
  MeTTa into Prolog and runs it on SWI-Prolog.
- **CeTTa** ([repository](https://github.com/zariuq/CeTTa)) is a C
  runtime; here it runs the PeTTa 1.0.6 dialect (`--lang petta@1.0.6`).

`compare_runtimes.py` proves the same theorems on both, checks that the
results are identical and reports the time.

## Result on our machine

Library theorems 30–80 (43 theorems), each proved from the library before it,
1000 goals per theorem, proof depth ≤ 4, one process per runtime, library
loading included:

| | PeTTa | CeTTa |
|---|---|---|
| proved | 38 | 38 |
| identical status, goal count and proof term | 43 / 43 | |
| time | 15.8 s | 187.1 s |

**PeTTa is about 12× faster** (11.9× in this run; an earlier run gave 8.4 s vs
106 s, 12.6×). Absolute times depend on the machine; the results do not,
because the search is limited by a goal budget, not by time.

On harder theorems the gap is larger. Theorems 501–518 (12 theorems that use
their whole budget of 1000 goals): PeTTa about 36 s; CeTTa had not finished
after more than 14 minutes, when we stopped it. So PeTTa is **more than 20×
faster** there (a lower bound: CeTTa's full time is unknown).

```bash
python3 compare_runtimes.py --from 501 --to 518   # PeTTa < 1 min; CeTTa > 14 min
```

## Try it yourself

Requirements: Linux (or macOS), Python 3, git, a C compiler and make.

**1. SWI-Prolog ≥ 9.3** (for PeTTa). On Ubuntu:

```bash
sudo add-apt-repository -y ppa:swi-prolog/stable
sudo apt update && sudo apt install -y swi-prolog-nox
swipl --version        # we used 11.0.1
```

**2. PeTTa**

```bash
git clone https://github.com/patham9/PeTTa.git ~/PeTTa
# we used commit ee5cacb6a6ecdd554a1c773aaf47e9a0f8a5af0f
```

**3. CeTTa**

```bash
git clone https://github.com/zariuq/CeTTa.git ~/CeTTa
cd ~/CeTTa && make
# we used commit 2c6dc292195d6af1f2cd7bb35179422828efff4f
```

**4. This repository**

```bash
git clone https://github.com/yenat/ai-mathematician.git
cd ai-mathematician/phase2/bc
```

**5. Run the comparison** (about 3–4 minutes, mostly CeTTa):

```bash
export PETTA=~/PeTTa/run.sh
export CETTA=~/CeTTa/cetta
python3 compare_runtimes.py            # theorems 30-80
python3 compare_runtimes.py --from 30 --to 120   # a larger range
```

Expected output:

```
theorems 30-80: 43 run
proved:  PeTTa 38, CeTTa 38
identical status, goal count and proof term: 43/43
time (one process, library load included): PeTTa 15.8 s, CeTTa 187.1 s  -> PeTTa 11.9x faster
```

The proofs of each run are in `results/compare_petta.jsonl` and
`results/compare_cetta.jsonl`.

## Other things to try

```bash
sh $PETTA ./test_bc.metta --silent                       # the 6 chainer tests on PeTTa
$CETTA --lang petta@1.0.6 test_bc.metta                  # the same tests on CeTTa
python3 run.py --from 30 --to 80 --out results/my.jsonl  # prove theorems (PeTTa)
python3 verify.py results/my.jsonl                       # check the proofs with the MeTTa kernel (CeTTa)
```

## What was needed for PeTTa

The chainer uses only core MeTTa. Two changes, both harmless on CeTTa:

1. `bc:peel` is declared `(-> %Undefined% ...)`. PeTTa infers parameter types
   at compile time, and on this function (which passes `($pf (: $p $A))` back
   to itself) the inferred type is cyclic and inference does not terminate.
2. The library is split into 8 files (`lib_0.metta` … `lib_7.metta`) of about
   1 MB, because PeTTa's parser runs out of stack on one 8.6 MB file.

## Full library run

All 999 theorems on PeTTa (`results/library_v3.jsonl`): 171 proved, all 171
accepted by the MeTTa kernel, no hints given; about 75 minutes of computing.
