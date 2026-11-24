# Case 1 of quotient_remainder_int with automatic hints (2026-11-20)

Goal quotient_remainder_int_nat, backend metta (MeTTa kernel check), depth-first
search, depth 40, budget 3000 steps. Hints: auto:K = top K of hints.metta plus
the logic core.

| K  | hints | steps | proved |
|----|-------|-------|--------|
| 15 | 19    | 3000  | no     |
| 20 | 24    | 3000  | no     |
| 25 | 29    | 64    | yes    |
| 30 | 32    | 64    | yes    |
| 35 | 37    | 67    | yes    |
| 40 | 42    | 67    | yes    |
| 50 | 52    | 3000  | no     |
| human 17 | 17 | 54 | yes   |

Before these changes only K = 30 proved it (64 steps); 15-25 and 35-60 failed.

What was wrong, found by adding one lemma at a time to a working list:

1. Missing lemmas: the proof needs andI, a purely logical lemma the similarity
   ranking puts at 29. Fix (hints.metta, hn:logic-core): every list also gets
   the purely logical lemmas cited by at least 40 library proofs before the
   goal (here FalseE, andI, orIL, orIR).
2. SingE (x in {y} -> x = y) fits every equation goal backward and turns it
   into a false membership. Fix (controller.metta, p2:stray-step?): a hinted
   lemma applied backward whose hypotheses mention a constant outside the
   goal's relevance set is tried last.
3. omega_ordsucc builds ordsucc x, ordsucc (ordsucc x), ... forward. Fix
   (p2:invents?): a closure step P x -> P (f x) whose f occurs nowhere in the
   state is tried last.
4. minus_add_SNo_distr: every equation lemma joined the relevance set and
   pulled in its hypotheses (SNo, then ordinal). Fix (p2:eq-fits?): an
   equation lemma extends the set only if one side uses relevant symbols only.

Below 25 the list misses Subq_omega_int (rank 23 of the ranking + core
offset); at 50 further noise lemmas (positions 45-50) derail the search.

Case 2 (quotient_remainder_int_neg): not proved with auto:25/30 in 5000 steps;
it was also never proved by search with its 43 human hints (3000/4000 steps).
16 of those 43 lemmas (SNo order and arithmetic) are not in the automatic list
at all (82 names), so case 2 needs a better hint source first.
