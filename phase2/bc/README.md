# Backward chainer over the library in typed-arrow format

The library in the format agreed on 2026-11-26 and a curried backward chainer
over it, after trueagi-io/chaining `experimental/lambda-abstraction` (bc).
Tactics are steps of the proof tree, so the chainer both searches and builds
the λ-term. Proofs are checked by the MeTTa kernel (`../metta/kernel.metta`).

```bash
python3 convert.py                        # ../metta/meglib.metta -> lib_0 .. lib_7.metta (round trip checked)
sh ~/petta-work/PeTTa/run.sh ./test_bc.metta --silent   # tests, on PeTTa
python3 run.py --from 30 --to 80          # prove theorems on PeTTa, each from the library before it (1000 goals each)
python3 verify.py results/bc.jsonl        # MeTTa kernel checks every proof found
```

## Format (`lib_0.metta` .. `lib_7.metta`)

| Lean | MeTTa |
|---|---|
| `axiom set : Type` | `(: set meg_Type)` |
| `def mgProp : Prop → Prop := fun x => x` | `(: (λ (: _b0 Prop) _b0) (-> Prop Prop))` `(= mgProp (λ (: _b0 Prop) _b0))` |
| `theorem andI : T := P` | `(: P T)` `(= andI P)` |
| `A → B`, `∀ x : T, B`, `fun x : T => b` | `(-> A B)`, `(∀ (: _bd T) B)`, `(λ (: _bd T) b)` |

`_bd` is the variable bound at depth d, counting `->`, `∀` and `λ`. The
export already named variables this way, so the de Bruijn levels are kept:
they coincide with the chainer's environment depth, and a hypothesis the
chainer introduces at depth d is `_bd`, as in the library's own proofs.
`convert.py` converts every record back and compares it with `meglib.metta`
(1160 / 1160 identical). The library is written in 8 parts of about 1 MB,
because PeTTa parses a file in one piece and runs out of stack on all
8.6 MB at once. `lib_order.metta` holds `(Order i name kind)`, so
each theorem is proved from the declarations before it only.

## The chainer (`bc.metta`)

As in the reference, a query is `(bc env depth k (: $prf THEOREM))` and the
result is the query with `$prf` filled by a proof tree whose arguments carry
their types, `((f (: a A)) (: b B))`; `bc:term` reduces it to the λ-term.

- **Lemmas as rules.** `(: P T) (= name P)` gives the rule `(: name T)` with
  T's binders replaced by MeTTa variables. Applying a lemma to an argument
  is then unification of its binder with the argument (dependent application
  by unification); no substitution code.
- **Goals and hypotheses are rigid** (`_bd` symbols); each use of a hypothesis
  opens a fresh copy.
- **Tactics are proof-tree steps:**

| tactic | proof tree | change to bc |
|---|---|---|
| intro | `(λ (: _bd A) body)` | the reference's abstraction step, typed, also for `∀` |
| apply / exact | `((h (: a1 A1)) … (: an An))` | the reference's application step, with the arguments read off h's type |
| unfold | none: conversion, the term is unchanged | a goal or hypothesis headed by a definition is replaced by its body |
| iff / and elimination | `(iffEL A B pf)`, `(andER A B pf)` | a hypothesis or lemma concluding `(iff A B)` is used as `(-> A B)` |
| rewrite, induction motive | `(h (λ (: x T) …) …)` | conclusion `($P a1 … an)`: `$P` := the goal with a1 … an abstracted |
| case split, ex elimination, ex falso | `(h G (λ …) (λ …))` | none: `meg_or`, `ex`, `meg_False` hypotheses unfold to ∀-encodings |

- **Where the order of recursion is changed** (the open question in the notes):
  1. a goal `(-> A B)` or `∀` is only introduced (intro is invertible);
  2. premises are proved fewest-unknowns first, and arguments of a type
     (`set`, `Prop`, ...) are left to unification;
  3. an application whose arguments unification fixes completely is free
     (the reference's KB and environment matches are free too);
  4. rules concluding a bare variable (FalseE, or/ex elimination lemmas) fit
     every goal and are off by default;
  5. a step may not bind a variable of the goal to an eigenvariable introduced
     after it (eigenvariable condition), and only closed terms count;
  6. rules are tried cheapest first: fewer premises, and a conclusion that
     fits every goal of its head, such as `(In $x $Y)`, last;
  7. a goal whose head is not a definition (`In`, `eq`, ...) may unfold one
     argument instead: `(In x (Sing x))` becomes `(In x (UPair x x))`;
  8. the binders of an unfolded goal may be renamed (α) but not
     instantiated: after the proof each is still a distinct variable or the
     eigenvariable of a later intro. Without this, PNo_downc_ref "proved"
     PNo_upc_ref (the `PNoLe` arguments matched in the opposite order).
- **Indexing.** Each rule is stored with every conclusion it offers: its own,
  either side of an `iff` or `meg_and`, and those reached by unfolding
  (`meg_not X` offers `meg_False`). The goal is unified with that conclusion
  inside the space match, so only rules that fit leave the space.
- **Budget.** Each theorem gets a fixed number of goals (fuel), with iterative
  deepening on the proof-tree depth (at most 4). A step budget, not a time
  limit, so a run gives the same result on a slower or busier machine.

## Results

Full run `results/library_v3.jsonl` (all 999 theorems, on PeTTa, depth ≤ 4,
1000 goals per theorem, with changes 7 and 8): 171 proved, 808 out of fuel,
19 failed, 1 crash (In_no2cycle). The MeTTa kernel accepts 171/171 (a test
that swaps two proofs is rejected 2/2).

The earlier MeTTa-only prover (`../metta/results/library_metta_v4.jsonl`,
778 theorems attempted, 346 of them stopped by memory) proves 181. Both: 121;
only this chainer: 50 (12 of them on theorems the earlier run never reached);
only the earlier prover: 60; together 231. The earlier prover used a hint list
of 30 chosen lemmas per theorem; this chainer searches the whole library.

Against the first run (`results/library_v2.jsonl`, 550 theorems, before
changes 7 and 8): 7 gained, 9 lost (In_rec_iii_eq, PNoEq_rel_strict_imv,
PNo_lenbdd_strict_imv_split, SNoLe_ref, SNoS_I2, bijI, bij_surj, injI,
neq_0_ordsucc): argument unfolding adds branches, and these now run out of
fuel. The tests (`test_bc.metta`, 6 of them) all pass; `no-capture` fails
with change 8 switched off.

## Runtime

Runs on PeTTa (`~/petta-work/PeTTa`, SWI-Prolog 11.0.1) by default and on
CeTTa (`run.py --runtime cetta`); the chainer uses only core MeTTa. Two
things were needed for PeTTa, and both are harmless on CeTTa:

- `bc:peel` is declared `%Undefined%`. PeTTa infers parameter types at
  compile time, and on `bc:peel`, which passes `($pf (: $p $A))` back to
  itself, the inferred type is cyclic and the inference never ends.
- The library is in 8 files (see Format).

The same results on both: the 6 tests, and theorems 30-80 (43 theorems; the
same status, goal count and proof term for each). PeTTa is faster: theorems
30-80 in one process take 8.4 s on PeTTa and 106 s on CeTTa, and the tests
take 9 s on PeTTa and 36 s on CeTTa, loading the library included.

`run.py` runs chunks of 25 theorems per process (the library is loaded once
per chunk), one process at a time by default, and survives a process that
crashes. The kernel check (`verify.py`) still uses CeTTa.
