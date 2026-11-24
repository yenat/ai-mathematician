# MeTTa checks the proofs

The Lean library is translated to MeTTa once. From then on, MeTTa checks the
library and runs tactics, and the proofs it builds are MeTTa terms checked by
a kernel written in MeTTa. Lean is not used at any later step. The format
follows the Metamath port in trueagi-io/chaining (`experimental/metamath`).

```bash
python3 export.py                                           # Lean -> meglib.metta, goals.metta; round trip
cetta --lang petta@1.0.6 check.metta                        # check the whole library in MeTTa
cetta --lang petta@1.0.6 replay.metta quotient_remainder_int_nat   # tactics -> proof -> kernel
python3 test_check.py; python3 test_tactics.py              # broken proofs and scripts are rejected
```

| file | what it is |
|---|---|
| `../Sexpr.lean` | the Lean → MeTTa translator; `#export_metta` (strict), `#metta_roundtrip`, `#export_type`, `#check_metta_proof` |
| `meglib.metta` | the library: `(MkIndexed i (MkAxiom name type))`, `(MkDefinition name body type)`, `(MkTheorem name proof type)` |
| `goals.metta` | test goals: `(Goal name index type)` |
| `kernel.metta` | the MeTTa kernel: types, β/η/let, unfolding of definitions |
| `check.metta` | checks the library in order, each entry against the ones before it |
| `tactics.metta` | `Intro`, `Have`, `Apply`, `Witness`, `Rewrite` as MeTTa atoms, each building a piece of proof term |
| `scripts.metta` | tactic scripts: `(Script name (tactic ...))` |
| `replay.metta` | runs a script, checks the proof, appends JSON with the proof as a MeTTa expression |
| `step.py` | runs a partial script and shows the open goals, for writing scripts by hand |

## Results (2026-11-13)

| | |
|---|---|
| Translation | 1160 / 1160 declarations translate back to exactly the Lean originals; a changed file is caught |
| Library check in MeTTa | 1160 / 1160 (21 axioms, 140 definitions, 999 theorems) in 96 s on CeTTa |
| Broken proofs | 6 / 6 rejected (wrong argument, wrong binder type, changed statement, another theorem's proof, lemma cited before it is proved, proof citing itself) |
| Case 1 of quotient_remainder_int | proved in MeTTa from 52 tactics, kernel-checked, 1.1 s; Lean's kernel also accepts the MeTTa proof term (offline audit) |
| Broken scripts | 5 / 5 fail, the original passes |

A result row (`results/replay.jsonl`):

```
{"goal": "quotient_remainder_int_nat", "proved": true,
 "tactics": "((Intro x1) (Intro h2) ... (Apply f325))",
 "proof": "(λ (_b0 set) (λ (_b1 (In _b0 (setminus omega (Sing meg_Empty)))) ...",
 "statement": "(∀ (_b0 set) (→ (In _b0 (setminus omega (Sing meg_Empty))) ...", "secs": 1.09}
```

## Phase 1's 877 proofs in MeTTa (2026-11-16)

`phase1_profile.py` compiles each of the 877 Phase 1 proofs
(`results/proof_bundle.jsonl`) as Phase 1 did and lists the constants its
proof term uses outside the library (`results/phase1_profile.jsonl`):

| Proofs | Use | MeTTa kernel |
|---|---|---|
| 55 | only library lemmas | **checked: 55 / 55** (`phase1_export.py`, `check_phase1.metta`, ~20 s); the same terms with proofs swapped between theorems: 0 / 55 |
| 822 | Lean's own logic as well: all 564 `grind`, all 51 `duper`, 207 others | **checked: 770 / 822** (2026-11-24, below): `grind` 561/564, others 205/207, `duper` 4/51 |

Each proof is checked against the library's own statement of its theorem,
with only the library before that theorem loaded.

**In total 825 of the 877 Phase 1 proofs are checked in MeTTa.**

### The 822 that use Lean's own logic (2026-11-24)

`phase1_core_export.py` writes each proof to `phase1_core/<goal>.metta`
together with every declaration outside the library it depends on,
dependencies first. `check_phase1_core.py` runs `check_phase1_core.metta` on
each, one CeTTa process per proof, 4 GB and 15 minutes each
(`results/phase1_core_check.jsonl`).

- Universe levels: the proofs have none of their own, so each Lean constant
  is written at the concrete levels it is used at (`Eq` at level 1 is
  `L.Eq@1`, with its type instantiated). Lean constants carry the prefix `L.`,
  so Lean's `True` cannot be confused with the library's `meg_True`.
- Assumed: Lean-core theorems (`Eq.symm`, `propext`, `grind`'s and Duper's
  lemmas), inductive types, constructors and recursors, with their
  statements, as the library's own 21 axioms are. Checked: Lean-core
  definitions (`Not`, `id`, `Eq.mpr`, ...), the Bridge lemmas, and Lean's
  auxiliary lemmas made for each proof. A Lean-core definition whose body
  could not be checked would be listed as assumed; in the final run none was.
- Kernel additions (`kernel.metta`), used only by these proofs: sorts above
  Type (`Sort_k`), projections (`proj`, e.g. `And.left`), recursor
  computation (iota), numerals with Lean's built-in arithmetic (`Nat.add`,
  `div`, `mod`, `ble`, `land`, ...), structure eta, and proof irrelevance
  (switched on by `check_phase1_core.metta` only).
- Regression with the final kernel: library 1160 / 1160 (78 s), `test_check.py`
  6 / 6 broken proofs rejected. A proof given another theorem's term, or one
  argument changed, is rejected.

| Kind | Checked | Not checked |
|---|---|---|
| `grind` | 561 / 564 | 3: 2 out of memory (18 and 37 million nodes), 1 time-out (8 million nodes) |
| other | 205 / 207 | 2: out of memory (`infiniteRamsey_lem`, `least_pos_int_lin_comb_ex`) |
| `duper` | 4 / 51 | 47: 35 time-outs, 12 out of memory |
| **total** | **770 / 822** | 52 |

Median time of an accepted proof: 1.1 s (maximum 234 s).

The `duper` proofs rest on Lean-auto's reflection: the proof makes the kernel
compute (look-ups in `BinTree`s, `Nat` arithmetic, structural recursion via
`brecOn`). With the additions above the kernel gets further through them
(If_ii_0: first a type mismatch, now past it), but CeTTa evaluates these
computations too slowly to finish in 15 minutes.

Lean's `let` is written `(letin (x T v) body)`: `let` is a MeTTa keyword.

## Speed (2026-11-16, idle machine, whole library: 1160 declarations)

| | input | time | peak memory |
|---|---|---|---|
| A: MeTTa, `check.metta` | its own file, `meglib.metta` | 89 s | 160 MB |
| A: Lean, `lean MegLib.lean` | its own file: parse, elaborate, kernel | 123 s | 3.2 GB |
| B: MeTTa kernel | `meglib.metta` | 89 s | 160 MB |
| B: Lean kernel, `#kernel_check_metta` (`../Sexpr.lean`) | the same `meglib.metta` terms, no elaboration, library not imported | 11 s | 1.7 GB |

A compares each system on its own format; B compares the two kernels on the
same terms (`meglib.metta` holds exactly `MegLib.lean`'s terms: the round
trip is exact). Lean's kernel is about 8x faster than the MeTTa kernel; the
MeTTa checker uses about 10x less memory.

## The search on MeTTa (2026-11-14)

The prover (`../cetta/`) now builds its tactics as MeTTa atoms and runs on
either backend, chosen by its 7th argument:

```bash
cd ../cetta
cetta --lang petta@1.0.6 prove.metta <names> <out.jsonl> 40 3000 600 <hints> metta   # no Lean
cetta --lang petta@1.0.6 prove.metta <names> <out.jsonl> 40 3000 600 <hints> lean    # as before
```

On `metta`, `mettahost.metta` keeps the proof states: each tactic runs in
`tactics.metta`, observations are written as Lean's `goal_sexpr` writes them,
and the finished script is replayed into one proof term that the MeTTa kernel
checks. Tracing the run (`strace -f -e execve`) shows no process other than
CeTTa itself.

| | Lean backend | MeTTa backend |
|---|---|---|
| Case 1 of quotient_remainder_int, 17 hints | 260 steps, 11 s; script identical to before the change | **PROVED, 259 steps, 7.9 s, kernel-checked in MeTTa**; Lean's kernel also accepts the proof (offline audit) |
| 19 sample theorems (depth 4, 300 steps) | 8 / 19, 615 s | **3 / 19, 37 s** (andI, binintersectE1, SNoR_0) |

6 of the 8 Lean proofs end with `grind`, which has no MeTTa tactic; the two
that do not are both found on the MeTTa backend.

## quotient_remainder_int, proved in MeTTa (2026-11-15)

```bash
cetta --lang petta@1.0.6 replay.metta quotient_remainder_int   # PROVED ..., kernel-checked, 2.0 s
```

The whole theorem (every n in ℤ, every m in ω∖{0}: n = q·m + r with q in ℤ,
r in m) is proved by a MeTTa tactic script of 175 tactics
(`scripts.metta`), replayed into one closed proof term and checked by the
MeTTa kernel. The term uses 63 library declarations, all before the theorem
(the latest is index 908 of 912), and neither the theorem itself nor the case
goals. Its statement is the library's own. Lean's kernel also accepts it
(offline audit, `#check_metta_proof`).

How the script was obtained:

| Part | Tactics | Source |
|---|---|---|
| split on the sign of n | `(Apply int_SNo_cases)` | the engine finds the property P by higher-order matching |
| case 1, n in ω | 50 | **found by the MeTTa search** (17 lemma hints from the human proof) |
| case 2, −n with n in ω | 122 | **written by hand following the human proof**, with `step.py` showing the open goals after each step |

Case 2 is not found by the search: it needs arithmetic normalisation (below).
So the theorem is proved and checked entirely in MeTTa, and the search finds
the half of it that needs no algebra.

## quotient_remainder_int: search results

The library proof splits on the sign of n (`int_SNo_cases`): case 1 n in ω,
case 2 −n with n in ω (both in `../cetta/prepare.py`, exported to
`goals.metta`).

| Goal | Hints | Lean backend | MeTTa backend |
|---|---|---|---|
| full theorem, depth 4 / 300 steps | none | not proved (18 s) | not proved (3.4 s) |
| full theorem, depth 40 / 5000 steps | none | not proved (769 s) | not proved up to step ~4,700, then CeTTa crashes (`results/CETTA_CRASH.md`) |
| case 1, depth 40 / 3000 steps | none | not proved (a Lean call timed out at step 178) | not proved (252 s) |
| case 1, depth 40 / 3000 steps | 17 | 260 steps | **proved**, 259 steps, 7.9 s |
| case 2, depth 40 / 3000 steps | 43 (`results/case2_hints.txt`) | not proved (207 s) | not proved (228 s) |

| case 2, + witness hints (`../cetta/witness_hints.metta`), 4000 steps | 43 | | not proved (296 s) |

Case 2 is out of reach of the current tactics on both backends, not short of
budget. Its library proof (1) uses witnesses built from the context,
−q and −q + (−1) with remainder m + (−r), where the search only tries objects
already present; (2) splits on r = 0 or r > 0 (`SNoLeE`); (3) rewrites
arithmetic in chains (associativity, distributing minus). The hints name the
lemmas but not the terms to build.

Added for case 2 (2026-11-15), each tested through the kernel
(`test_tactics.py`, 8/8):

- `(RewriteRev e h)`: rewrite with an equation right to left (searched after
  the lemma steps, and only for equations whose right side is a compound term).
- Witness hints: terms to try as witnesses, per goal, from the human proof,
  with `_1`, `_2` filled by objects in context.
- Case splits on "A or B" facts, as an ordinary (costed) search step.
- Higher-order matching for an unknown function applied to a bound variable,
  so `(Apply int_SNo_cases)` finds the property P itself. With both cases as
  lemmas, the full theorem is then proved and kernel-checked as
  `λ m hm. int_SNo_cases P (case1 m hm) (case2 m hm)`.

With witness hints the case-2 search does try −q, −q + (−1) and m + (−r), and
then stalls in the algebra: 702 rewrite attempts, 39 successful, mostly
`minus_add_SNo_distr` and `mul_SNo_minus_distrL` at the wrong places. Showing
−(q·m + r) = (−q − 1)·m + (m − r) needs a definite chain of associativity and
distributivity rewrites, which depth-first search over all rewrites does not
find. This is the same missing piece as `grind` in the sample theorems:
arithmetic normalisation (Lean's `ring`).

## Not yet

- Lean's `grind` has no MeTTa counterpart: the 5 sample proofs that need it
  are lost on the MeTTa backend until its steps exist as MeTTa rules.
- `IffRefine` (refine with an equivalence) has no MeTTa version yet.
- Case 2 of quotient_remainder_int: needs compound witnesses, a case split on r and
  arithmetic rewriting (above); the full theorem waits on it.
- Long MeTTa-backend runs (~4,700 steps) hit a CeTTa runtime crash.
