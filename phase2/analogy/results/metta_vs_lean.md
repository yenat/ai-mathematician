# MeTTa proofs and their Lean translations

291 theorems proved by the MeTTa prover. MeTTa kernel accepts 291/291; Lean accepts 291/291; both 291/291.

## andI (#37)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x69 : Prop, (forall x70 : Prop, (x69 -> (x70 -> ((and x69) x70)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 _b0) (λ (: _b3 _b1) (λ (: _b4 Prop) (λ (: _b5 (-> _b0 (-> _b1 _b4))) (_b5 _b2 _b3)))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : v1 => (fun v4 : v2 => (fun v5 : Prop => (fun v6 : (v1 -> (v2 -> v5)) => ((v6 v3) v4)))))))
```

## orIL (#38)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x77 : Prop, (forall x78 : Prop, (x77 -> ((or x77) x78))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 _b0) (λ (: _b3 Prop) (λ (: _b4 (-> _b0 _b3)) (λ (: _b5 (-> _b1 _b3)) (_b4 _b2)))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : v1 => (fun v4 : Prop => (fun v5 : (v1 -> v4) => (fun v6 : (v2 -> v4) => (v5 v3)))))))
```

## orIR (#39)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x85 : Prop, (forall x86 : Prop, (x86 -> ((or x85) x86))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 _b1) (λ (: _b3 Prop) (λ (: _b4 (-> _b0 _b3)) (λ (: _b5 (-> _b1 _b3)) (_b5 _b2)))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : v2 => (fun v4 : Prop => (fun v5 : (v1 -> v4) => (fun v6 : (v2 -> v4) => (v6 v3)))))))
```

## iffI (#40)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x93 : Prop, (forall x94 : Prop, ((x93 -> x94) -> ((x94 -> x93) -> ((iff x93) x94)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (-> _b0 _b1)) (λ (: _b3 (-> _b1 _b0)) (andI (-> _b0 _b1) (-> _b1 _b0) (λ (: _b4 _b0) (_b2 _b4)) (λ (: _b4 _b1) (_b3 _b4)))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : (v1 -> v2) => (fun v4 : (v2 -> v1) => ((((andI (v1 -> v2)) (v2 -> v1)) (fun v5 : v1 => (v3 v5))) (fun v6 : v2 => (v4 v6)))))))
```

## pred_ext (#41)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x97 : (set -> Prop), (forall x98 : (set -> Prop), ((forall x99 : set, ((iff (x97 x99)) (x98 x99))) -> (((eq (set -> Prop)) x97) x98))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set Prop)) (λ (: _b1 (-> set Prop)) (λ (: _b2 (∀ (: _b2 set) (iff (_b0 _b2) (_b1 _b2)))) (func_ext set Prop _b0 _b1 (λ (: _b3 set) (prop_ext (_b0 _b3) (_b1 _b3) (_b2 _b3)))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> Prop) => (fun v2 : (set -> Prop) => (fun v3 : (forall v4 : set, ((iff (v1 v4)) (v2 v4))) => (((((func_ext set) Prop) v1) v2) (fun v5 : set => (((prop_ext (v1 v5)) (v2 v5)) (v3 v5)))))))
```

## EmptyE (#43)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x107 : set, ((nIn x107) Empty))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 meg_Empty)) (EmptyAx (λ (: _b2 Prop) (λ (: _b3 (∀ (: _b3 set) (-> ((λ (: _b4 set) (In _b4 meg_Empty)) _b3) _b2))) (_b3 _b0 _b1))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) Empty) => (EmptyAx (fun v3 : Prop => (fun v4 : (forall v5 : set, (((fun v6 : set => ((In v6) Empty)) v5) -> v3)) => ((v4 v1) v2))))))
```

## PowerI (#44)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x113 : set, (forall x114 : set, (((Subq x114) x113) -> ((In x114) (Power x113)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (Subq _b1 _b0)) (PowerEq _b0 _b1 (In _b1 (Power _b0)) (λ (: _b3 (-> (In _b1 (Power _b0)) (Subq _b1 _b0))) (λ (: _b4 (-> (Subq _b1 _b0) (In _b1 (Power _b0)))) (_b4 _b2)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((Subq v2) v1) => ((((PowerEq v1) v2) ((In v2) (Power v1))) (fun v4 : (((In v2) (Power v1)) -> ((Subq v2) v1)) => (fun v5 : (((Subq v2) v1) -> ((In v2) (Power v1))) => (v5 v3)))))))
```

## Subq_Empty (#45)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x119 : set, ((Subq Empty) x119))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 meg_Empty)) (EmptyE _b1 _b2 (In _b1 _b0)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) Empty) => (((EmptyE v2) v3) ((In v2) v1)))))
```

## Empty_In_Power (#46)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x123 : set, ((In Empty) (Power x123)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (PowerI _b0 meg_Empty (Subq_Empty _b0)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (((PowerI v1) Empty) (Subq_Empty v1)))
```

## FalseE (#48)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (False -> (forall x163 : Prop, x163))
```
Proof (MeTTa):
```
(λ (: _b0 meg_False) (λ (: _b1 Prop) (_b0 _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : False => (fun v2 : Prop => (v1 v2)))
```

## andEL (#49)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x165 : Prop, (forall x166 : Prop, (((and x165) x166) -> x165)))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (meg_and _b0 _b1)) (_b2 _b0 (λ (: _b3 _b0) (λ (: _b4 _b1) _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : ((and v1) v2) => ((v3 v1) (fun v4 : v1 => (fun v5 : v2 => v4))))))
```

## andER (#50)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x172 : Prop, (forall x173 : Prop, (((and x172) x173) -> x173)))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (meg_and _b0 _b1)) (_b2 _b1 (λ (: _b3 _b0) (λ (: _b4 _b1) _b4))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : ((and v1) v2) => ((v3 v2) (fun v4 : v1 => (fun v5 : v2 => v5))))))
```

## and3I (#51)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x179 : Prop, (forall x180 : Prop, (forall x181 : Prop, (x179 -> (x180 -> (x181 -> ((and ((and x179) x180)) x181)))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 _b0) (λ (: _b4 _b1) (λ (: _b5 _b2) (andI (meg_and _b0 _b1) _b2 (andI _b0 _b1 _b3 _b4) _b5)))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : v1 => (fun v5 : v2 => (fun v6 : v3 => ((((andI ((and v1) v2)) v3) ((((andI v1) v2) v4) v5)) v6)))))))
```

## and3E (#52)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x188 : Prop, (forall x189 : Prop, (forall x190 : Prop, (((and ((and x188) x189)) x190) -> (forall x191 : Prop, ((x188 -> (x189 -> (x190 -> x191))) -> x191))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 (meg_and (meg_and _b0 _b1) _b2)) (λ (: _b4 Prop) (λ (: _b5 (-> _b0 (-> _b1 (-> _b2 _b4)))) (_b5 (andEL _b0 _b1 (andEL (meg_and _b0 _b1) _b2 _b3)) (andER _b0 _b1 (andEL (meg_and _b0 _b1) _b2 _b3)) (andER (meg_and _b0 _b1) _b2 _b3))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : ((and ((and v1) v2)) v3) => (fun v5 : Prop => (fun v6 : (v1 -> (v2 -> (v3 -> v5))) => (((v6 (((andEL v1) v2) (((andEL ((and v1) v2)) v3) v4))) (((andER v1) v2) (((andEL ((and v1) v2)) v3) v4))) (((andER ((and v1) v2)) v3) v4))))))))
```

## or3I1 (#53)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x202 : Prop, (forall x203 : Prop, (forall x204 : Prop, (x202 -> ((or ((or x202) x203)) x204)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 _b0) (orIL (meg_or _b0 _b1) _b2 (orIL _b0 _b1 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : v1 => (((orIL ((or v1) v2)) v3) (((orIL v1) v2) v4))))))
```

## or3I2 (#54)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x209 : Prop, (forall x210 : Prop, (forall x211 : Prop, (x210 -> ((or ((or x209) x210)) x211)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 _b1) (orIL (meg_or _b0 _b1) _b2 (orIR _b0 _b1 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : v2 => (((orIL ((or v1) v2)) v3) (((orIR v1) v2) v4))))))
```

## or3I3 (#55)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x216 : Prop, (forall x217 : Prop, (forall x218 : Prop, (x218 -> ((or ((or x216) x217)) x218)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 _b2) (orIR (meg_or _b0 _b1) _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : v3 => (((orIR ((or v1) v2)) v3) v4)))))
```

## or3E (#56)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x222 : Prop, (forall x223 : Prop, (forall x224 : Prop, (((or ((or x222) x223)) x224) -> (forall x225 : Prop, ((x222 -> x225) -> ((x223 -> x225) -> ((x224 -> x225) -> x225))))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 (meg_or (meg_or _b0 _b1) _b2)) (λ (: _b4 Prop) (λ (: _b5 (-> _b0 _b4)) (λ (: _b6 (-> _b1 _b4)) (λ (: _b7 (-> _b2 _b4)) (_b3 _b4 (λ (: _b8 (meg_or _b0 _b1)) (_b8 _b4 (λ (: _b9 _b0) (_b5 _b9)) (λ (: _b9 _b1) (_b6 _b9)))) (λ (: _b8 _b2) (_b7 _b8)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : ((or ((or v1) v2)) v3) => (fun v5 : Prop => (fun v6 : (v1 -> v5) => (fun v7 : (v2 -> v5) => (fun v8 : (v3 -> v5) => (((v4 v5) (fun v9 : ((or v1) v2) => (((v9 v5) (fun v10 : v1 => (v6 v10))) (fun v11 : v2 => (v7 v11))))) (fun v12 : v3 => (v8 v12)))))))))))
```

## and4I (#57)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x235 : Prop, (forall x236 : Prop, (forall x237 : Prop, (forall x238 : Prop, (x235 -> (x236 -> (x237 -> (x238 -> ((and ((and ((and x235) x236)) x237)) x238)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 Prop) (λ (: _b4 _b0) (λ (: _b5 _b1) (λ (: _b6 _b2) (λ (: _b7 _b3) (and3I (meg_and _b0 _b1) _b2 _b3 (andI _b0 _b1 _b4 _b5) _b6 _b7)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : Prop => (fun v5 : v1 => (fun v6 : v2 => (fun v7 : v3 => (fun v8 : v4 => ((((((and3I ((and v1) v2)) v3) v4) ((((andI v1) v2) v5) v6)) v7) v8)))))))))
```

## and5I (#58)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x247 : Prop, (forall x248 : Prop, (forall x249 : Prop, (forall x250 : Prop, (forall x251 : Prop, (x247 -> (x248 -> (x249 -> (x250 -> (x251 -> ((and ((and ((and ((and x247) x248)) x249)) x250)) x251)))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 Prop) (λ (: _b4 Prop) (λ (: _b5 _b0) (λ (: _b6 _b1) (λ (: _b7 _b2) (λ (: _b8 _b3) (λ (: _b9 _b4) (and3I (meg_and (meg_and _b0 _b1) _b2) _b3 _b4 (and3I _b0 _b1 _b2 _b5 _b6 _b7) _b8 _b9)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : Prop => (fun v5 : Prop => (fun v6 : v1 => (fun v7 : v2 => (fun v8 : v3 => (fun v9 : v4 => (fun v10 : v5 => ((((((and3I ((and ((and v1) v2)) v3)) v4) v5) ((((((and3I v1) v2) v3) v6) v7) v8)) v9) v10)))))))))))
```

## and6I (#59)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x262 : Prop, (forall x263 : Prop, (forall x264 : Prop, (forall x265 : Prop, (forall x266 : Prop, (forall x267 : Prop, (x262 -> (x263 -> (x264 -> (x265 -> (x266 -> (x267 -> ((and ((and ((and ((and ((and x262) x263)) x264)) x265)) x266)) x267)))))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 Prop) (λ (: _b4 Prop) (λ (: _b5 Prop) (λ (: _b6 _b0) (λ (: _b7 _b1) (λ (: _b8 _b2) (λ (: _b9 _b3) (λ (: _b10 _b4) (λ (: _b11 _b5) (and3I (meg_and (meg_and (meg_and _b0 _b1) _b2) _b3) _b4 _b5 (and4I _b0 _b1 _b2 _b3 _b6 _b7 _b8 _b9) _b10 _b11)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : Prop => (fun v5 : Prop => (fun v6 : Prop => (fun v7 : v1 => (fun v8 : v2 => (fun v9 : v3 => (fun v10 : v4 => (fun v11 : v5 => (fun v12 : v6 => ((((((and3I ((and ((and ((and v1) v2)) v3)) v4)) v5) v6) ((((((((and4I v1) v2) v3) v4) v7) v8) v9) v10)) v11) v12)))))))))))))
```

## and7I (#60)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x280 : Prop, (forall x281 : Prop, (forall x282 : Prop, (forall x283 : Prop, (forall x284 : Prop, (forall x285 : Prop, (forall x286 : Prop, (x280 -> (x281 -> (x282 -> (x283 -> (x284 -> (x285 -> (x286 -> ((and ((and ((and ((and ((and ((and x280) x281)) x282)) x283)) x284)) x285)) x286)))))))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 Prop) (λ (: _b4 Prop) (λ (: _b5 Prop) (λ (: _b6 Prop) (λ (: _b7 _b0) (λ (: _b8 _b1) (λ (: _b9 _b2) (λ (: _b10 _b3) (λ (: _b11 _b4) (λ (: _b12 _b5) (λ (: _b13 _b6) (and3I (meg_and (meg_and (meg_and (meg_and _b0 _b1) _b2) _b3) _b4) _b5 _b6 (and5I _b0 _b1 _b2 _b3 _b4 _b7 _b8 _b9 _b10 _b11) _b12 _b13)))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : Prop => (fun v5 : Prop => (fun v6 : Prop => (fun v7 : Prop => (fun v8 : v1 => (fun v9 : v2 => (fun v10 : v3 => (fun v11 : v4 => (fun v12 : v5 => (fun v13 : v6 => (fun v14 : v7 => ((((((and3I ((and ((and ((and ((and v1) v2)) v3)) v4)) v5)) v6) v7) ((((((((((and5I v1) v2) v3) v4) v5) v8) v9) v10) v11) v12)) v13) v14)))))))))))))))
```

## not_or_and_demorgan (#61)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x301 : Prop, (forall x302 : Prop, ((not ((or x301) x302)) -> ((and (not x301)) (not x302)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (meg_not (meg_or _b0 _b1))) (andI (meg_not _b0) (meg_not _b1) (λ (: _b3 _b0) (_b2 (orIL _b0 _b1 _b3))) (λ (: _b3 _b1) (_b2 (orIR _b0 _b1 _b3)))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : (not ((or v1) v2)) => ((((andI (not v1)) (not v2)) (fun v4 : v1 => (v3 (((orIL v1) v2) v4)))) (fun v5 : v2 => (v3 (((orIR v1) v2) v5)))))))
```

## not_ex_all_demorgan_i (#62)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x308 : (set -> Prop), ((not ((ex set) (fun x309 : set => (x308 x309)))) -> (forall x310 : set, (not (x308 x310)))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set Prop)) (λ (: _b1 (meg_not (ex set (λ (: _b1 set) (_b0 _b1))))) (λ (: _b2 set) (λ (: _b3 (_b0 _b2)) (_b1 (λ (: _b4 Prop) (λ (: _b5 (∀ (: _b5 set) (-> ((λ (: _b6 set) (_b0 _b6)) _b5) _b4))) (_b5 _b2 _b3))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> Prop) => (fun v2 : (not ((ex set) (fun v3 : set => (v1 v3)))) => (fun v4 : set => (fun v5 : (v1 v4) => (v2 (fun v6 : Prop => (fun v7 : (forall v8 : set, (((fun v9 : set => (v1 v9)) v8) -> v6)) => ((v7 v4) v5))))))))
```

## iffEL (#63)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x319 : Prop, (forall x320 : Prop, (((iff x319) x320) -> (x319 -> x320))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (iff _b0 _b1)) (λ (: _b3 _b0) (andEL (-> _b0 _b1) (-> _b1 _b0) _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : ((iff v1) v2) => (fun v4 : v1 => ((((andEL (v1 -> v2)) (v2 -> v1)) v3) v4)))))
```

## iffER (#64)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x323 : Prop, (forall x324 : Prop, (((iff x323) x324) -> (x324 -> x323))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (iff _b0 _b1)) (λ (: _b3 _b1) (andER (-> _b0 _b1) (-> _b1 _b0) _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : ((iff v1) v2) => (fun v4 : v2 => ((((andER (v1 -> v2)) (v2 -> v1)) v3) v4)))))
```

## iff_refl (#65)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x327 : Prop, ((iff x327) x327))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (iffI _b0 _b0 (λ (: _b1 _b0) _b1) (λ (: _b1 _b0) _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => ((((iffI v1) v1) (fun v2 : v1 => v2)) (fun v3 : v1 => v3)))
```

## iff_sym (#66)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x331 : Prop, (forall x332 : Prop, (((iff x331) x332) -> ((iff x332) x331))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (iff _b0 _b1)) (iffI _b1 _b0 (λ (: _b3 _b1) (iffER _b0 _b1 _b2 _b3)) (λ (: _b3 _b0) (iffEL _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : ((iff v1) v2) => ((((iffI v2) v1) (fun v4 : v2 => ((((iffER v1) v2) v3) v4))) (fun v5 : v1 => ((((iffEL v1) v2) v3) v5))))))
```

## iff_trans (#67)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x338 : Prop, (forall x339 : Prop, (forall x340 : Prop, (((iff x338) x339) -> (((iff x339) x340) -> ((iff x338) x340))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 Prop) (λ (: _b3 (iff _b0 _b1)) (λ (: _b4 (iff _b1 _b2)) (iffI _b0 _b2 (λ (: _b5 _b0) (iffEL _b1 _b2 _b4 (iffEL _b0 _b1 _b3 _b5))) (λ (: _b5 _b2) (iffER _b0 _b1 _b3 (iffER _b1 _b2 _b4 _b5)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : Prop => (fun v4 : ((iff v1) v2) => (fun v5 : ((iff v2) v3) => ((((iffI v1) v3) (fun v6 : v1 => ((((iffEL v2) v3) v5) ((((iffEL v1) v2) v4) v6)))) (fun v7 : v3 => ((((iffER v1) v2) v4) ((((iffER v2) v3) v5) v7)))))))))
```

## eq_i_tra (#68)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x352 : set, (forall x353 : set, (forall x354 : set, ((((eq set) x352) x353) -> ((((eq set) x353) x354) -> (((eq set) x352) x354))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (eq set _b0 _b1)) (λ (: _b4 (eq set _b1 _b2)) (_b4 (λ (: _b5 set) (λ (: _b6 set) (eq set _b0 _b5))) _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (((eq set) v1) v2) => (fun v5 : (((eq set) v2) v3) => ((v5 (fun v6 : set => (fun v7 : set => (((eq set) v1) v6)))) v4))))))
```

## neq_i_sym (#69)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x362 : set, (forall x363 : set, ((((neq set) x362) x363) -> (((neq set) x363) x362))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (neq set _b0 _b1)) (λ (: _b3 (eq set _b1 _b0)) (_b2 (_b3 (λ (: _b4 set) (λ (: _b5 set) (eq set _b4 _b5))) _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (((neq set) v1) v2) => (fun v4 : (((eq set) v2) v1) => (v3 ((v4 (fun v5 : set => (fun v6 : set => (((eq set) v5) v6)))) v4))))))
```

## prop_ext_2 (#71)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x379 : Prop, (forall x380 : Prop, ((x379 -> x380) -> ((x380 -> x379) -> (((eq Prop) x379) x380)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (-> _b0 _b1)) (λ (: _b3 (-> _b1 _b0)) (prop_ext _b0 _b1 (andI (-> _b0 _b1) (-> _b1 _b0) (λ (: _b4 _b0) (_b2 _b4)) (λ (: _b4 _b1) (_b3 _b4))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : (v1 -> v2) => (fun v4 : (v2 -> v1) => (((prop_ext v1) v2) ((((andI (v1 -> v2)) (v2 -> v1)) (fun v5 : v1 => (v3 v5))) (fun v6 : v2 => (v4 v6))))))))
```

## Subq_ref (#72)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x385 : set, ((Subq x385) x385))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 _b0)) _b2)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) v1) => v3)))
```

## Subq_tra (#73)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x389 : set, (forall x390 : set, (forall x391 : set, (((Subq x389) x390) -> (((Subq x390) x391) -> ((Subq x389) x391))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (Subq _b0 _b1)) (λ (: _b4 (Subq _b1 _b2)) (λ (: _b5 set) (λ (: _b6 (In _b5 _b0)) (_b4 _b5 (_b3 _b5 _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((Subq v1) v2) => (fun v5 : ((Subq v2) v3) => (fun v6 : set => (fun v7 : ((In v6) v1) => ((v5 v6) ((v4 v6) v7)))))))))
```

## Empty_Subq_eq (#74)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x399 : set, (((Subq x399) Empty) -> (((eq set) x399) Empty)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (Subq _b0 meg_Empty)) (set_ext _b0 meg_Empty _b1 (Subq_Empty _b0))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((Subq v1) Empty) => ((((set_ext v1) Empty) v2) (Subq_Empty v1))))
```

## Empty_eq (#75)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x402 : set, ((forall x403 : set, ((nIn x403) x402)) -> (((eq set) x402) Empty)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (∀ (: _b1 set) (nIn _b1 _b0))) (Empty_Subq_eq _b0 (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (_b1 _b2 _b3 (In _b2 meg_Empty)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (forall v3 : set, ((nIn v3) v1)) => ((Empty_Subq_eq v1) (fun v4 : set => (fun v5 : ((In v4) v1) => (((v2 v4) v5) ((In v4) Empty)))))))
```

## UnionE (#77)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x424 : set, (forall x425 : set, (((In x425) (Union x424)) -> ((ex set) (fun x426 : set => ((and ((In x425) x426)) ((In x426) x424)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 (Union _b0))) (iffEL (In _b1 (Union _b0)) (ex set (λ (: _b3 set) (meg_and (In _b1 _b3) (In _b3 _b0)))) (UnionEq _b0 _b1) _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) (Union v1)) => ((((iffEL ((In v2) (Union v1))) ((ex set) (fun v4 : set => ((and ((In v2) v4)) ((In v4) v1))))) ((UnionEq v1) v2)) v3))))
```

## UnionE_impred (#78)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x430 : set, (forall x431 : set, (((In x431) (Union x430)) -> (forall x432 : Prop, ((forall x433 : set, (((In x431) x433) -> (((In x433) x430) -> x432))) -> x432)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 (Union _b0))) (λ (: _b3 Prop) (λ (: _b4 (∀ (: _b4 set) (-> (In _b1 _b4) (-> (In _b4 _b0) _b3)))) (UnionE _b0 _b1 _b2 _b3 (λ (: _b5 set) (λ (: _b6 ((λ (: _b6 set) (meg_and (In _b1 _b6) (In _b6 _b0))) _b5)) (_b4 _b5 (andEL (In _b1 _b5) (In _b5 _b0) _b6) (andER (In _b1 _b5) (In _b5 _b0) _b6))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) (Union v1)) => (fun v4 : Prop => (fun v5 : (forall v6 : set, (((In v2) v6) -> (((In v6) v1) -> v4))) => (((((UnionE v1) v2) v3) v4) (fun v7 : set => (fun v8 : ((fun v9 : set => ((and ((In v2) v9)) ((In v9) v1))) v7) => (((v5 v7) (((andEL ((In v2) v7)) ((In v7) v1)) v8)) (((andER ((In v2) v7)) ((In v7) v1)) v8))))))))))
```

## PowerE (#79)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x443 : set, (forall x444 : set, (((In x444) (Power x443)) -> ((Subq x444) x443))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 (Power _b0))) (iffEL (In _b1 (Power _b0)) (Subq _b1 _b0) (PowerEq _b0 _b1) _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) (Power v1)) => ((((iffEL ((In v2) (Power v1))) ((Subq v2) v1)) ((PowerEq v1) v2)) v3))))
```

## Self_In_Power (#80)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x449 : set, ((In x449) (Power x449)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (iffER (In _b0 (Power _b0)) (Subq _b0 _b0) (PowerEq _b0 _b0) (Subq_ref _b0)))
```
Proof (Lean):
```lean
exact (fun v1 : set => ((((iffER ((In v1) (Power v1))) ((Subq v1) v1)) ((PowerEq v1) v1)) (Subq_ref v1)))
```

## exactly1of2_I1 (#85)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x489 : Prop, (forall x490 : Prop, (x489 -> ((not x490) -> ((exactly1of2 x489) x490)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 _b0) (λ (: _b3 (meg_not _b1)) (orIL (meg_and _b0 (meg_not _b1)) (meg_and (meg_not _b0) _b1) (andI _b0 (meg_not _b1) _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : v1 => (fun v4 : (not v2) => (((orIL ((and v1) (not v2))) ((and (not v1)) v2)) ((((andI v1) (not v2)) v3) v4))))))
```

## exactly1of2_I2 (#86)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x495 : Prop, (forall x496 : Prop, ((not x495) -> (x496 -> ((exactly1of2 x495) x496)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (meg_not _b0)) (λ (: _b3 _b1) (exactly1of2_I1 (meg_and (meg_not _b0) _b1) _b0 (andI (meg_not _b0) _b1 _b2 _b3) _b2 (exactly1of2 _b0 _b1) (λ (: _b4 (meg_and (meg_and (meg_not _b0) _b1) (meg_not _b0))) (orIR (meg_and _b0 (meg_not _b1)) (meg_and (meg_not _b0) _b1) (andEL (meg_and (meg_not _b0) _b1) (meg_not _b0) _b4))) (λ (: _b4 (meg_and (meg_not (meg_and (meg_not _b0) _b1)) _b0)) (_b2 (andER (meg_not (meg_and (meg_not _b0) _b1)) _b0 _b4) (exactly1of2 _b0 _b1))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : (not v1) => (fun v4 : v2 => (((((((exactly1of2_I1 ((and (not v1)) v2)) v1) ((((andI (not v1)) v2) v3) v4)) v3) ((exactly1of2 v1) v2)) (fun v5 : ((and ((and (not v1)) v2)) (not v1)) => (((orIR ((and v1) (not v2))) ((and (not v1)) v2)) (((andEL ((and (not v1)) v2)) (not v1)) v5)))) (fun v6 : ((and (not ((and (not v1)) v2))) v1) => ((v3 (((andER (not ((and (not v1)) v2))) v1) v6)) ((exactly1of2 v1) v2))))))))
```

## exactly1of2_E (#87)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x501 : Prop, (forall x502 : Prop, (((exactly1of2 x501) x502) -> (forall x503 : Prop, ((x501 -> ((not x502) -> x503)) -> (((not x501) -> (x502 -> x503)) -> x503))))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (exactly1of2 _b0 _b1)) (λ (: _b3 Prop) (λ (: _b4 (-> _b0 (-> (meg_not _b1) _b3))) (λ (: _b5 (-> (meg_not _b0) (-> _b1 _b3))) (_b2 _b3 (λ (: _b6 (meg_and _b0 (meg_not _b1))) (_b4 (andEL _b0 (meg_not _b1) _b6) (andER _b0 (meg_not _b1) _b6))) (λ (: _b6 (meg_and (meg_not _b0) _b1)) (_b5 (andEL (meg_not _b0) _b1 _b6) (andER (meg_not _b0) _b1 _b6))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : ((exactly1of2 v1) v2) => (fun v4 : Prop => (fun v5 : (v1 -> ((not v2) -> v4)) => (fun v6 : ((not v1) -> (v2 -> v4)) => (((v3 v4) (fun v7 : ((and v1) (not v2)) => ((v5 (((andEL v1) (not v2)) v7)) (((andER v1) (not v2)) v7)))) (fun v8 : ((and (not v1)) v2) => ((v6 (((andEL (not v1)) v2) v8)) (((andER (not v1)) v2) v8))))))))))
```

## exactly1of2_or (#88)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x512 : Prop, (forall x513 : Prop, (((exactly1of2 x512) x513) -> ((or x512) x513))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 (exactly1of2 _b0 _b1)) (exactly1of2_E _b0 _b1 _b2 (meg_or _b0 _b1) (λ (: _b3 _b0) (λ (: _b4 (meg_not _b1)) (orIL _b0 _b1 _b3))) (λ (: _b3 (meg_not _b0)) (λ (: _b4 _b1) (orIR _b0 _b1 _b4)))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : Prop => (fun v3 : ((exactly1of2 v1) v2) => ((((((exactly1of2_E v1) v2) v3) ((or v1) v2)) (fun v4 : v1 => (fun v5 : (not v2) => (((orIL v1) v2) v4)))) (fun v6 : (not v1) => (fun v7 : v2 => (((orIR v1) v2) v7)))))))
```

## ReplE (#90)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x539 : set, (forall x540 : (set -> set), (forall x541 : set, (((In x541) ((Repl x539) (fun x542 : set => (x540 x542)))) -> ((ex set) (fun x543 : set => ((and ((In x543) x539)) (((eq set) x541) (x540 x543)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Repl _b0 (λ (: _b3 set) (_b1 _b3))))) (iffEL (In _b2 (Repl _b0 (λ (: _b4 set) (_b1 _b4)))) (ex set (λ (: _b4 set) (meg_and (In _b4 _b0) (eq set _b2 (_b1 _b4))))) (ReplEq _b0 _b1 _b2) _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) ((Repl v1) (fun v5 : set => (v2 v5)))) => ((((iffEL ((In v3) ((Repl v1) (fun v6 : set => (v2 v6))))) ((ex set) (fun v7 : set => ((and ((In v7) v1)) (((eq set) v3) (v2 v7)))))) (((ReplEq v1) v2) v3)) v4)))))
```

## ReplE_impred (#91)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x553 : set, (forall x554 : (set -> set), (forall x555 : set, (((In x555) ((Repl x553) (fun x556 : set => (x554 x556)))) -> (forall x557 : Prop, ((forall x558 : set, (((In x558) x553) -> ((((eq set) x555) (x554 x558)) -> x557))) -> x557))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Repl _b0 (λ (: _b3 set) (_b1 _b3))))) (λ (: _b4 Prop) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 _b0) (-> (eq set _b2 (_b1 _b5)) _b4)))) (ReplE _b0 _b1 _b2 _b3 _b4 (λ (: _b6 set) (λ (: _b7 ((λ (: _b7 set) (meg_and (In _b7 _b0) (eq set _b2 (_b1 _b7)))) _b6)) (_b5 _b6 (andEL (In _b6 _b0) (eq set _b2 (_b1 _b6)) _b7) (andER (In _b6 _b0) (eq set _b2 (_b1 _b6)) _b7)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) ((Repl v1) (fun v5 : set => (v2 v5)))) => (fun v6 : Prop => (fun v7 : (forall v8 : set, (((In v8) v1) -> ((((eq set) v3) (v2 v8)) -> v6))) => ((((((ReplE v1) v2) v3) v4) v6) (fun v9 : set => (fun v10 : ((fun v11 : set => ((and ((In v11) v1)) (((eq set) v3) (v2 v11)))) v9) => (((v7 v9) (((andEL ((In v9) v1)) (((eq set) v3) (v2 v9))) v10)) (((andER ((In v9) v1)) (((eq set) v3) (v2 v9))) v10)))))))))))
```

## ReplE' (#92)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x576 : set, (forall x577 : (set -> set), (forall x578 : (set -> Prop), ((forall x579 : set, (((In x579) x576) -> (x578 (x577 x579)))) -> (forall x580 : set, (((In x580) ((Repl x576) (fun x581 : set => (x577 x581)))) -> (x578 x580)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 (-> set Prop)) (λ (: _b3 (∀ (: _b3 set) (-> (In _b3 _b0) (_b2 (_b1 _b3))))) (λ (: _b4 set) (λ (: _b5 (In _b4 (Repl _b0 (λ (: _b5 set) (_b1 _b5))))) (ReplE_impred _b0 _b1 _b4 _b5 (_b2 _b4) (λ (: _b6 set) (λ (: _b7 (In _b6 _b0)) (λ (: _b8 (eq set _b4 (_b1 _b6))) (_b8 (λ (: _b9 set) (λ (: _b10 set) (_b2 _b10))) (_b3 _b6 _b7))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : (set -> Prop) => (fun v4 : (forall v5 : set, (((In v5) v1) -> (v3 (v2 v5)))) => (fun v6 : set => (fun v7 : ((In v6) ((Repl v1) (fun v8 : set => (v2 v8)))) => ((((((ReplE_impred v1) v2) v6) v7) (v3 v6)) (fun v9 : set => (fun v10 : ((In v9) v1) => (fun v11 : (((eq set) v6) (v2 v9)) => ((v11 (fun v12 : set => (fun v13 : set => (v3 v13)))) ((v4 v9) v10))))))))))))
```

## Repl_invol_eq (#97)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x687 : (set -> Prop), (forall x688 : (set -> set), ((forall x689 : set, ((x687 x689) -> (((eq set) (x688 (x688 x689))) x689))) -> (forall x690 : set, ((forall x691 : set, (((In x691) x690) -> (x687 x691))) -> (((eq set) ((Repl ((Repl x690) (fun x692 : set => (x688 x692)))) (fun x693 : set => (x688 x693)))) x690))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set Prop)) (λ (: _b1 (-> set set)) (λ (: _b2 (∀ (: _b2 set) (-> (_b0 _b2) (eq set (_b1 (_b1 _b2)) _b2)))) (λ (: _b3 set) (λ (: _b4 (∀ (: _b4 set) (-> (In _b4 _b3) (_b0 _b4)))) (Repl_inv_eq _b0 _b1 _b1 (λ (: _b5 set) (λ (: _b6 (_b0 _b5)) (_b2 _b5 _b6))) _b3 (λ (: _b5 set) (λ (: _b6 (In _b5 _b3)) (_b4 _b5 _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> Prop) => (fun v2 : (set -> set) => (fun v3 : (forall v4 : set, ((v1 v4) -> (((eq set) (v2 (v2 v4))) v4))) => (fun v5 : set => (fun v6 : (forall v7 : set, (((In v7) v5) -> (v1 v7))) => ((((((Repl_inv_eq v1) v2) v2) (fun v8 : set => (fun v9 : (v1 v8) => ((v3 v8) v9)))) v5) (fun v10 : set => (fun v11 : ((In v10) v5) => ((v6 v10) v11)))))))))
```

## SingI (#108)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x779 : set, ((In x779) (Sing x779)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (UPairI1 _b0 _b0))
```
Proof (Lean):
```lean
exact (fun v1 : set => ((UPairI1 v1) v1))
```

## binunionI1 (#111)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x790 : set, (forall x791 : set, (forall x792 : set, (((In x792) x790) -> ((In x792) ((binunion x790) x791))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (UnionI (UPair _b0 _b1) _b2 _b0 _b3 (UPairI1 _b0 _b1))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) v1) => (((((UnionI ((UPair v1) v2)) v3) v1) v4) ((UPairI1 v1) v2))))))
```

## binunionI2 (#112)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x797 : set, (forall x798 : set, (forall x799 : set, (((In x799) x798) -> ((In x799) ((binunion x797) x798))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 _b1)) (UnionI (UPair _b0 _b1) _b2 _b1 _b3 (UPairI2 _b0 _b1))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) v2) => (((((UnionI ((UPair v1) v2)) v3) v2) v4) ((UPairI2 v1) v2))))))
```

## binunionE' (#114)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x820 : set, (forall x821 : set, (forall x822 : set, (forall x823 : Prop, ((((In x822) x820) -> x823) -> ((((In x822) x821) -> x823) -> (((In x822) ((binunion x820) x821)) -> x823)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 Prop) (λ (: _b4 (-> (In _b2 _b0) _b3)) (λ (: _b5 (-> (In _b2 _b1) _b3)) (λ (: _b6 (In _b2 (binunion _b0 _b1))) (binunionE _b0 _b1 _b2 _b6 _b3 (λ (: _b7 (In _b2 _b0)) (_b4 _b7)) (λ (: _b7 (In _b2 _b1)) (_b5 _b7))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : Prop => (fun v5 : (((In v3) v1) -> v4) => (fun v6 : (((In v3) v2) -> v4) => (fun v7 : ((In v3) ((binunion v1) v2)) => (((((((binunionE v1) v2) v3) v7) v4) (fun v8 : ((In v3) v1) => (v5 v8))) (fun v9 : ((In v3) v2) => (v6 v9))))))))))
```

## binunion_com_Subq (#116)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x851 : set, (forall x852 : set, ((Subq ((binunion x851) x852)) ((binunion x852) x851))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (binunion _b0 _b1))) (binunionE' _b0 _b1 _b2 (In _b2 (binunion _b1 _b0)) (λ (: _b4 (In _b2 _b0)) (binunionI2 _b1 _b0 _b2 _b4)) (λ (: _b4 (In _b2 _b1)) (binunionI1 _b1 _b0 _b2 _b4)) _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((binunion v1) v2)) => (((((((binunionE' v1) v2) v3) ((In v3) ((binunion v2) v1))) (fun v5 : ((In v3) v1) => ((((binunionI2 v2) v1) v3) v5))) (fun v6 : ((In v3) v2) => ((((binunionI1 v2) v1) v3) v6))) v4)))))
```

## binunion_com (#117)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x859 : set, (forall x860 : set, (((eq set) ((binunion x859) x860)) ((binunion x860) x859))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (set_ext (binunion _b0 _b1) (binunion _b1 _b0) (binunion_com_Subq _b0 _b1) (binunion_com_Subq _b1 _b0))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => ((((set_ext ((binunion v1) v2)) ((binunion v2) v1)) ((binunion_com_Subq v1) v2)) ((binunion_com_Subq v2) v1))))
```

## binunion_idr (#119)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x871 : set, (((eq set) ((binunion x871) Empty)) x871))
```
Proof (MeTTa):
```
(λ (: _b0 set) (eq_i_tra (binunion _b0 meg_Empty) (binunion meg_Empty _b0) _b0 (binunion_com _b0 meg_Empty) (binunion_idl _b0)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (((((eq_i_tra ((binunion v1) Empty)) ((binunion Empty) v1)) v1) ((binunion_com v1) Empty)) (binunion_idl v1)))
```

## binunion_Subq_1 (#120)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x875 : set, (forall x876 : set, ((Subq x875) ((binunion x875) x876))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (binunionI1 _b0 _b1 _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) v1) => ((((binunionI1 v1) v2) v3) v4)))))
```

## binunion_Subq_2 (#121)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x877 : set, (forall x878 : set, ((Subq x878) ((binunion x877) x878))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 _b1)) (binunionI2 _b0 _b1 _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) v2) => ((((binunionI2 v1) v2) v3) v4)))))
```

## binunion_Subq_min (#122)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x879 : set, (forall x880 : set, (forall x881 : set, (((Subq x879) x881) -> (((Subq x880) x881) -> ((Subq ((binunion x879) x880)) x881))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (Subq _b0 _b2)) (λ (: _b4 (Subq _b1 _b2)) (λ (: _b5 set) (λ (: _b6 (In _b5 (binunion _b0 _b1))) (binunionE' _b1 _b0 _b5 (In _b5 _b2) (λ (: _b7 (In _b5 _b1)) (_b4 _b5 _b7)) (λ (: _b7 (In _b5 _b0)) (_b3 _b5 _b7)) (binunion_com_Subq _b0 _b1 _b5 _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((Subq v1) v3) => (fun v5 : ((Subq v2) v3) => (fun v6 : set => (fun v7 : ((In v6) ((binunion v1) v2)) => (((((((binunionE' v2) v1) v6) ((In v6) v3)) (fun v8 : ((In v6) v2) => ((v5 v6) v8))) (fun v9 : ((In v6) v1) => ((v4 v6) v9))) ((((binunion_com_Subq v1) v2) v6) v7)))))))))
```

## famunionE_impred (#128)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x940 : set, (forall x941 : (set -> set), (forall x942 : set, (((In x942) ((famunion x940) (fun x943 : set => (x941 x943)))) -> (forall x944 : Prop, ((forall x945 : set, (((In x945) x940) -> (((In x942) (x941 x945)) -> x944))) -> x944))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 (famunion _b0 (λ (: _b3 set) (_b1 _b3))))) (λ (: _b4 Prop) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 _b0) (-> (In _b2 (_b1 _b5)) _b4)))) (famunionE _b0 _b1 _b2 _b3 _b4 (λ (: _b6 set) (λ (: _b7 ((λ (: _b7 set) (meg_and (In _b7 _b0) (In _b2 (_b1 _b7)))) _b6)) (_b5 _b6 (andEL (In _b6 _b0) (In _b2 (_b1 _b6)) _b7) (andER (In _b6 _b0) (In _b2 (_b1 _b6)) _b7)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) ((famunion v1) (fun v5 : set => (v2 v5)))) => (fun v6 : Prop => (fun v7 : (forall v8 : set, (((In v8) v1) -> (((In v3) (v2 v8)) -> v6))) => ((((((famunionE v1) v2) v3) v4) v6) (fun v9 : set => (fun v10 : ((fun v11 : set => ((and ((In v11) v1)) ((In v3) (v2 v11)))) v9) => (((v7 v9) (((andEL ((In v9) v1)) ((In v3) (v2 v9))) v10)) (((andER ((In v9) v1)) ((In v3) (v2 v9))) v10)))))))))))
```

## SepE1 (#135)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1108 : set, (forall x1109 : (set -> Prop), (forall x1110 : set, (((In x1110) ((Sep x1108) (fun x1111 : set => (x1109 x1111)))) -> ((In x1110) x1108)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Sep _b0 (λ (: _b3 set) (_b1 _b3))))) (andEL (In _b2 _b0) (_b1 _b2) (SepE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : set => (fun v4 : ((In v3) ((Sep v1) (fun v5 : set => (v2 v5)))) => (((andEL ((In v3) v1)) (v2 v3)) ((((SepE v1) v2) v3) v4))))))
```

## SepE2 (#136)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1118 : set, (forall x1119 : (set -> Prop), (forall x1120 : set, (((In x1120) ((Sep x1118) (fun x1121 : set => (x1119 x1121)))) -> (x1119 x1120)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Sep _b0 (λ (: _b3 set) (_b1 _b3))))) (andER (In _b2 _b0) (_b1 _b2) (SepE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : set => (fun v4 : ((In v3) ((Sep v1) (fun v5 : set => (v2 v5)))) => (((andER ((In v3) v1)) (v2 v3)) ((((SepE v1) v2) v3) v4))))))
```

## Sep_Empty (#137)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1128 : (set -> Prop), (((eq set) ((Sep Empty) (fun x1129 : set => (x1128 x1129)))) Empty))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set Prop)) (Empty_Subq_eq (Sep meg_Empty (λ (: _b1 set) (_b0 _b1))) (λ (: _b1 set) (λ (: _b2 (In _b1 (Sep meg_Empty (λ (: _b2 set) (_b0 _b2))))) (andEL (In _b1 meg_Empty) (_b0 _b1) (SepE meg_Empty _b0 _b1 _b2))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> Prop) => ((Empty_Subq_eq ((Sep Empty) (fun v2 : set => (v1 v2)))) (fun v3 : set => (fun v4 : ((In v3) ((Sep Empty) (fun v5 : set => (v1 v5)))) => (((andEL ((In v3) Empty)) (v1 v3)) ((((SepE Empty) v1) v3) v4))))))
```

## Sep_Subq (#138)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1134 : set, (forall x1135 : (set -> Prop), ((Subq ((Sep x1134) (fun x1136 : set => (x1135 x1136)))) x1134)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Sep _b0 (λ (: _b3 set) (_b1 _b3))))) (andEL (In _b2 _b0) (_b1 _b2) (SepE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : set => (fun v4 : ((In v3) ((Sep v1) (fun v5 : set => (v2 v5)))) => (((andEL ((In v3) v1)) (v2 v3)) ((((SepE v1) v2) v3) v4))))))
```

## Sep_In_Power (#139)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1137 : set, (forall x1138 : (set -> Prop), ((In ((Sep x1137) (fun x1139 : set => (x1138 x1139)))) (Power x1137))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (iffER (In (Sep _b0 (λ (: _b2 set) (_b1 _b2))) (Power _b0)) (Subq (Sep _b0 (λ (: _b2 set) (_b1 _b2))) _b0) (PowerEq _b0 (Sep _b0 (λ (: _b2 set) (_b1 _b2)))) (Sep_Subq _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => ((((iffER ((In ((Sep v1) (fun v3 : set => (v2 v3)))) (Power v1))) ((Subq ((Sep v1) (fun v4 : set => (v2 v4)))) v1)) ((PowerEq v1) ((Sep v1) (fun v5 : set => (v2 v5))))) ((Sep_Subq v1) v2))))
```

## ReplSepE_impred (#143)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1188 : set, (forall x1189 : (set -> Prop), (forall x1190 : (set -> set), (forall x1191 : set, (((In x1191) (((ReplSep x1188) (fun x1192 : set => (x1189 x1192))) (fun x1193 : set => (x1190 x1193)))) -> (forall x1194 : Prop, ((forall x1195 : set, (((In x1195) x1188) -> ((x1189 x1195) -> ((((eq set) x1191) (x1190 x1195)) -> x1194)))) -> x1194)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 (-> set set)) (λ (: _b3 set) (λ (: _b4 (In _b3 (ReplSep _b0 (λ (: _b4 set) (_b1 _b4)) (λ (: _b4 set) (_b2 _b4))))) (λ (: _b5 Prop) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b0) (-> (_b1 _b6) (-> (eq set _b3 (_b2 _b6)) _b5))))) (ReplSepE _b0 _b1 _b2 _b3 _b4 _b5 (λ (: _b7 set) (λ (: _b8 ((λ (: _b8 set) (meg_and (meg_and (In _b8 _b0) (_b1 _b8)) (eq set _b3 (_b2 _b8)))) _b7)) (_b6 _b7 (andEL (In _b7 _b0) (_b1 _b7) (andEL (meg_and (In _b7 _b0) (_b1 _b7)) (eq set _b3 (_b2 _b7)) _b8)) (andER (In _b7 _b0) (_b1 _b7) (andEL (meg_and (In _b7 _b0) (_b1 _b7)) (eq set _b3 (_b2 _b7)) _b8)) (andER (meg_and (In _b7 _b0) (_b1 _b7)) (eq set _b3 (_b2 _b7)) _b8))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : (set -> set) => (fun v4 : set => (fun v5 : ((In v4) (((ReplSep v1) (fun v6 : set => (v2 v6))) (fun v7 : set => (v3 v7)))) => (fun v8 : Prop => (fun v9 : (forall v10 : set, (((In v10) v1) -> ((v2 v10) -> ((((eq set) v4) (v3 v10)) -> v8)))) => (((((((ReplSepE v1) v2) v3) v4) v5) v8) (fun v11 : set => (fun v12 : ((fun v13 : set => ((and ((and ((In v13) v1)) (v2 v13))) (((eq set) v4) (v3 v13)))) v11) => ((((v9 v11) (((andEL ((In v11) v1)) (v2 v11)) (((andEL ((and ((In v11) v1)) (v2 v11))) (((eq set) v4) (v3 v11))) v12))) (((andER ((In v11) v1)) (v2 v11)) (((andEL ((and ((In v11) v1)) (v2 v11))) (((eq set) v4) (v3 v11))) v12))) (((andER ((and ((In v11) v1)) (v2 v11))) (((eq set) v4) (v3 v11))) v12))))))))))))
```

## binintersectE1 (#147)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1230 : set, (forall x1231 : set, (forall x1232 : set, (((In x1232) ((binintersect x1230) x1231)) -> ((In x1232) x1230)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (binintersect _b0 _b1))) (andEL (In _b2 _b0) (In _b2 _b1) (binintersectE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((binintersect v1) v2)) => (((andEL ((In v3) v1)) ((In v3) v2)) ((((binintersectE v1) v2) v3) v4))))))
```

## binintersectE2 (#148)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1238 : set, (forall x1239 : set, (forall x1240 : set, (((In x1240) ((binintersect x1238) x1239)) -> ((In x1240) x1239)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (binintersect _b0 _b1))) (andER (In _b2 _b0) (In _b2 _b1) (binintersectE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((binintersect v1) v2)) => (((andER ((In v3) v1)) ((In v3) v2)) ((((binintersectE v1) v2) v3) v4))))))
```

## binintersect_Subq_1 (#149)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1246 : set, (forall x1247 : set, ((Subq ((binintersect x1246) x1247)) x1246)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (binintersect _b0 _b1))) (andEL (In _b2 _b0) (In _b2 _b1) (binintersectE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((binintersect v1) v2)) => (((andEL ((In v3) v1)) ((In v3) v2)) ((((binintersectE v1) v2) v3) v4))))))
```

## binintersect_Subq_2 (#150)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1248 : set, (forall x1249 : set, ((Subq ((binintersect x1248) x1249)) x1249)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (binintersect _b0 _b1))) (andER (In _b2 _b0) (In _b2 _b1) (binintersectE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((binintersect v1) v2)) => (((andER ((In v3) v1)) ((In v3) v2)) ((((binintersectE v1) v2) v3) v4))))))
```

## binintersect_Subq_max (#152)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1257 : set, (forall x1258 : set, (forall x1259 : set, (((Subq x1259) x1257) -> (((Subq x1259) x1258) -> ((Subq x1259) ((binintersect x1257) x1258)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (Subq _b2 _b0)) (λ (: _b4 (Subq _b2 _b1)) (λ (: _b5 set) (λ (: _b6 (In _b5 _b2)) (binintersectI _b0 _b1 _b5 (_b3 _b5 _b6) (_b4 _b5 _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((Subq v3) v1) => (fun v5 : ((Subq v3) v2) => (fun v6 : set => (fun v7 : ((In v6) v3) => (((((binintersectI v1) v2) v6) ((v4 v6) v7)) ((v5 v6) v7)))))))))
```

## binintersect_com_Subq (#153)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1267 : set, (forall x1268 : set, ((Subq ((binintersect x1267) x1268)) ((binintersect x1268) x1267))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (binintersect_Subq_max _b1 _b0 (binintersect _b0 _b1) (binintersect_Subq_2 _b0 _b1) (binintersect_Subq_1 _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (((((binintersect_Subq_max v2) v1) ((binintersect v1) v2)) ((binintersect_Subq_2 v1) v2)) ((binintersect_Subq_1 v1) v2))))
```

## binintersect_com (#154)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1271 : set, (forall x1272 : set, (((eq set) ((binintersect x1271) x1272)) ((binintersect x1272) x1271))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (set_ext (binintersect _b0 _b1) (binintersect _b1 _b0) (binintersect_com_Subq _b0 _b1) (binintersect_com_Subq _b1 _b0))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => ((((set_ext ((binintersect v1) v2)) ((binintersect v2) v1)) ((binintersect_com_Subq v1) v2)) ((binintersect_com_Subq v2) v1))))
```

## setminusE1 (#158)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1295 : set, (forall x1296 : set, (forall x1297 : set, (((In x1297) ((setminus x1295) x1296)) -> ((In x1297) x1295)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (setminus _b0 _b1))) (andEL (In _b2 _b0) (nIn _b2 _b1) (setminusE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((setminus v1) v2)) => (((andEL ((In v3) v1)) ((nIn v3) v2)) ((((setminusE v1) v2) v3) v4))))))
```

## setminusE2 (#159)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1303 : set, (forall x1304 : set, (forall x1305 : set, (((In x1305) ((setminus x1303) x1304)) -> ((nIn x1305) x1304)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (setminus _b0 _b1))) (andER (In _b2 _b0) (nIn _b2 _b1) (setminusE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((setminus v1) v2)) => (((andER ((In v3) v1)) ((nIn v3) v2)) ((((setminusE v1) v2) v3) v4))))))
```

## setminus_Subq (#160)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1311 : set, (forall x1312 : set, ((Subq ((setminus x1311) x1312)) x1311)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (setminus _b0 _b1))) (andEL (In _b2 _b0) (nIn _b2 _b1) (setminusE _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((setminus v1) v2)) => (((andEL ((In v3) v1)) ((nIn v3) v2)) ((((setminusE v1) v2) v3) v4))))))
```

## setminus_In_Power (#161)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1313 : set, (forall x1314 : set, ((In ((setminus x1313) x1314)) (Power x1313))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (iffER (In (setminus _b0 _b1) (Power _b0)) (Subq (setminus _b0 _b1) _b0) (PowerEq _b0 (setminus _b0 _b1)) (setminus_Subq _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => ((((iffER ((In ((setminus v1) v2)) (Power v1))) ((Subq ((setminus v1) v2)) v1)) ((PowerEq v1) ((setminus v1) v2))) ((setminus_Subq v1) v2))))
```

## ordsuccI1 (#166)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1350 : set, ((Subq x1350) (ordsucc x1350)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 _b0)) (binunion_Subq_1 _b0 (Sing _b0) _b1 _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) v1) => ((((binunion_Subq_1 v1) (Sing v1)) v2) v3))))
```

## ordsuccI2 (#167)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1354 : set, ((In x1354) (ordsucc x1354)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (binunion_Subq_2 _b0 (Sing _b0) _b0 (SingI _b0)))
```
Proof (Lean):
```lean
exact (fun v1 : set => ((((binunion_Subq_2 v1) (Sing v1)) v1) (SingI v1)))
```

## neq_0_ordsucc (#169)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1363 : set, (((neq set) Empty) (ordsucc x1363)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (eq set meg_Empty (ordsucc _b0))) (EmptyE _b0 (_b1 (λ (: _b2 set) (λ (: _b3 set) (In _b0 _b3))) (ordsuccI2 _b0)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (((eq set) Empty) (ordsucc v1)) => ((EmptyE v1) ((v2 (fun v3 : set => (fun v4 : set => ((In v1) v4)))) (ordsuccI2 v1)))))
```

## neq_ordsucc_0 (#170)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1369 : set, (((neq set) (ordsucc x1369)) Empty))
```
Proof (MeTTa):
```
(λ (: _b0 set) (neq_i_sym meg_Empty (ordsucc _b0) (neq_0_ordsucc _b0)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (((neq_i_sym Empty) (ordsucc v1)) (neq_0_ordsucc v1)))
```

## In_0_1 (#172)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((In Empty) (ordsucc Empty))
```
Proof (MeTTa):
```
(ordsuccI2 meg_Empty)
```
Proof (Lean):
```lean
exact (ordsuccI2 Empty)
```

## In_0_2 (#173)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((In Empty) (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(ordsuccI1 (ordsucc meg_Empty) meg_Empty (ordsuccI2 meg_Empty))
```
Proof (Lean):
```lean
exact (((ordsuccI1 (ordsucc Empty)) Empty) (ordsuccI2 Empty))
```

## In_1_2 (#174)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((In (ordsucc Empty)) (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(ordsuccI2 (ordsucc meg_Empty))
```
Proof (Lean):
```lean
exact (ordsuccI2 (ordsucc Empty))
```

## nat_0 (#176)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (nat_p Empty)
```
Proof (MeTTa):
```
(λ (: _b0 (-> set Prop)) (λ (: _b1 (_b0 meg_Empty)) (λ (: _b2 (∀ (: _b2 set) (-> (_b0 _b2) (_b0 (ordsucc _b2))))) _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> Prop) => (fun v2 : (v1 Empty) => (fun v3 : (forall v4 : set, ((v1 v4) -> (v1 (ordsucc v4)))) => v2)))
```

## nat_ordsucc (#177)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1396 : set, ((nat_p x1396) -> (nat_p (ordsucc x1396))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (nat_p _b0)) (λ (: _b2 (-> set Prop)) (λ (: _b3 (_b2 meg_Empty)) (λ (: _b4 (∀ (: _b4 set) (-> (_b2 _b4) (_b2 (ordsucc _b4))))) (_b1 (λ (: _b5 set) (_b2 (ordsucc _b5))) (_b4 meg_Empty _b3) (λ (: _b5 set) (λ (: _b6 ((λ (: _b6 set) (_b2 (ordsucc _b6))) _b5)) (_b4 (ordsucc _b5) _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (nat_p v1) => (fun v3 : (set -> Prop) => (fun v4 : (v3 Empty) => (fun v5 : (forall v6 : set, ((v3 v6) -> (v3 (ordsucc v6)))) => (((v2 (fun v7 : set => (v3 (ordsucc v7)))) ((v5 Empty) v4)) (fun v8 : set => (fun v9 : ((fun v10 : set => (v3 (ordsucc v10))) v8) => ((v5 (ordsucc v8)) v9)))))))))
```

## nat_1 (#178)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (nat_p (ordsucc Empty))
```
Proof (MeTTa):
```
(nat_ordsucc meg_Empty nat_0)
```
Proof (Lean):
```lean
exact ((nat_ordsucc Empty) nat_0)
```

## nat_2 (#179)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (nat_p (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(nat_ordsucc (ordsucc meg_Empty) nat_1)
```
Proof (Lean):
```lean
exact ((nat_ordsucc (ordsucc Empty)) nat_1)
```

## nat_0_in_ordsucc (#180)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1403 : set, ((nat_p x1403) -> ((In Empty) (ordsucc x1403))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (nat_p _b0)) (_b1 (λ (: _b2 set) (In meg_Empty (ordsucc _b2))) (ordsuccI2 meg_Empty) (λ (: _b2 set) (λ (: _b3 ((λ (: _b3 set) (In meg_Empty (ordsucc _b3))) _b2)) (ordsuccI1 (ordsucc _b2) meg_Empty _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (nat_p v1) => (((v2 (fun v3 : set => ((In Empty) (ordsucc v3)))) (ordsuccI2 Empty)) (fun v4 : set => (fun v5 : ((fun v6 : set => ((In Empty) (ordsucc v6))) v4) => (((ordsuccI1 (ordsucc v4)) Empty) v5))))))
```

## nat_inv_impred (#184)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1472 : (set -> Prop), ((x1472 Empty) -> ((forall x1473 : set, ((nat_p x1473) -> (x1472 (ordsucc x1473)))) -> (forall x1474 : set, ((nat_p x1474) -> (x1472 x1474))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set Prop)) (λ (: _b1 (_b0 meg_Empty)) (λ (: _b2 (∀ (: _b2 set) (-> (nat_p _b2) (_b0 (ordsucc _b2))))) (λ (: _b3 set) (λ (: _b4 (nat_p _b3)) (nat_ind _b0 _b1 (λ (: _b5 set) (λ (: _b6 (nat_p _b5)) (λ (: _b7 (_b0 _b5)) (_b2 _b5 _b6)))) _b3 _b4))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> Prop) => (fun v2 : (v1 Empty) => (fun v3 : (forall v4 : set, ((nat_p v4) -> (v1 (ordsucc v4)))) => (fun v5 : set => (fun v6 : (nat_p v5) => (((((nat_ind v1) v2) (fun v7 : set => (fun v8 : (nat_p v7) => (fun v9 : (v1 v7) => ((v3 v7) v8))))) v5) v6))))))
```

## nat_ordsucc_trans (#188)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1529 : set, ((nat_p x1529) -> (forall x1530 : set, (((In x1530) (ordsucc x1529)) -> ((Subq x1530) x1529)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (nat_p _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 (ordsucc _b0))) (ordsuccE _b0 _b2 _b3 (Subq _b2 _b0) (λ (: _b4 (In _b2 _b0)) (nat_trans _b0 _b1 _b2 _b4)) (λ (: _b4 (eq set _b2 _b0)) (λ (: _b5 set) (λ (: _b6 (In _b5 _b2)) (_b4 (λ (: _b7 set) (λ (: _b8 set) (In _b5 _b7))) _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (nat_p v1) => (fun v3 : set => (fun v4 : ((In v3) (ordsucc v1)) => ((((((ordsuccE v1) v3) v4) ((Subq v3) v1)) (fun v5 : ((In v3) v1) => ((((nat_trans v1) v2) v3) v5))) (fun v6 : (((eq set) v3) v1) => (fun v7 : set => (fun v8 : ((In v7) v3) => ((v6 (fun v9 : set => (fun v10 : set => ((In v7) v9)))) v8)))))))))
```

## injI (#193)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1639 : set, (forall x1640 : set, (forall x1641 : (set -> set), ((forall x1642 : set, (((In x1642) x1639) -> ((In (x1641 x1642)) x1640))) -> ((forall x1643 : set, (((In x1643) x1639) -> (forall x1644 : set, (((In x1644) x1639) -> ((((eq set) (x1641 x1643)) (x1641 x1644)) -> (((eq set) x1643) x1644)))))) -> (((inj x1639) x1640) x1641))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set set)) (λ (: _b3 (∀ (: _b3 set) (-> (In _b3 _b0) (In (_b2 _b3) _b1)))) (λ (: _b4 (∀ (: _b4 set) (-> (In _b4 _b0) (∀ (: _b6 set) (-> (In _b6 _b0) (-> (eq set (_b2 _b4) (_b2 _b6)) (eq set _b4 _b6))))))) (λ (: _b5 Prop) (λ (: _b6 (-> (∀ (: _b6 set) (-> (In _b6 _b0) (In (_b2 _b6) _b1))) (-> (∀ (: _b7 set) (-> (In _b7 _b0) (∀ (: _b9 set) (-> (In _b9 _b0) (-> (eq set (_b2 _b7) (_b2 _b9)) (eq set _b7 _b9)))))) _b5))) (_b6 (λ (: _b7 set) (λ (: _b8 (In _b7 _b0)) (_b3 _b7 _b8))) (λ (: _b7 set) (λ (: _b8 (In _b7 _b0)) (λ (: _b9 set) (λ (: _b10 (In _b9 _b0)) (λ (: _b11 (eq set (_b2 _b7) (_b2 _b9))) (_b4 _b7 _b8 _b9 _b10 _b11))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> set) => (fun v4 : (forall v5 : set, (((In v5) v1) -> ((In (v3 v5)) v2))) => (fun v6 : (forall v7 : set, (((In v7) v1) -> (forall v8 : set, (((In v8) v1) -> ((((eq set) (v3 v7)) (v3 v8)) -> (((eq set) v7) v8)))))) => (fun v9 : Prop => (fun v10 : ((forall v11 : set, (((In v11) v1) -> ((In (v3 v11)) v2))) -> ((forall v12 : set, (((In v12) v1) -> (forall v13 : set, (((In v13) v1) -> ((((eq set) (v3 v12)) (v3 v13)) -> (((eq set) v12) v13)))))) -> v9)) => ((v10 (fun v14 : set => (fun v15 : ((In v14) v1) => ((v4 v14) v15)))) (fun v16 : set => (fun v17 : ((In v16) v1) => (fun v18 : set => (fun v19 : ((In v18) v1) => (fun v20 : (((eq set) (v3 v16)) (v3 v18)) => (((((v6 v16) v17) v18) v19) v20))))))))))))))
```

## bijI (#196)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1697 : set, (forall x1698 : set, (forall x1699 : (set -> set), ((forall x1700 : set, (((In x1700) x1697) -> ((In (x1699 x1700)) x1698))) -> ((forall x1701 : set, (((In x1701) x1697) -> (forall x1702 : set, (((In x1702) x1697) -> ((((eq set) (x1699 x1701)) (x1699 x1702)) -> (((eq set) x1701) x1702)))))) -> ((forall x1703 : set, (((In x1703) x1698) -> ((ex set) (fun x1704 : set => ((and ((In x1704) x1697)) (((eq set) (x1699 x1704)) x1703)))))) -> (((bij x1697) x1698) x1699)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set set)) (λ (: _b3 (∀ (: _b3 set) (-> (In _b3 _b0) (In (_b2 _b3) _b1)))) (λ (: _b4 (∀ (: _b4 set) (-> (In _b4 _b0) (∀ (: _b6 set) (-> (In _b6 _b0) (-> (eq set (_b2 _b4) (_b2 _b6)) (eq set _b4 _b6))))))) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 _b1) (ex set (λ (: _b7 set) (meg_and (In _b7 _b0) (eq set (_b2 _b7) _b5))))))) (and3I (∀ (: _b6 set) (-> (In _b6 _b0) (In (_b2 _b6) _b1))) (∀ (: _b6 set) (-> (In _b6 _b0) (∀ (: _b8 set) (-> (In _b8 _b0) (-> (eq set (_b2 _b6) (_b2 _b8)) (eq set _b6 _b8)))))) (∀ (: _b6 set) (-> (In _b6 _b1) (ex set (λ (: _b8 set) (meg_and (In _b8 _b0) (eq set (_b2 _b8) _b6)))))) (λ (: _b6 set) (λ (: _b7 (In _b6 _b0)) (_b3 _b6 _b7))) (λ (: _b6 set) (λ (: _b7 (In _b6 _b0)) (λ (: _b8 set) (λ (: _b9 (In _b8 _b0)) (λ (: _b10 (eq set (_b2 _b6) (_b2 _b8))) (_b4 _b6 _b7 _b8 _b9 _b10)))))) (λ (: _b6 set) (λ (: _b7 (In _b6 _b1)) (_b5 _b6 _b7))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> set) => (fun v4 : (forall v5 : set, (((In v5) v1) -> ((In (v3 v5)) v2))) => (fun v6 : (forall v7 : set, (((In v7) v1) -> (forall v8 : set, (((In v8) v1) -> ((((eq set) (v3 v7)) (v3 v8)) -> (((eq set) v7) v8)))))) => (fun v9 : (forall v10 : set, (((In v10) v2) -> ((ex set) (fun v11 : set => ((and ((In v11) v1)) (((eq set) (v3 v11)) v10)))))) => ((((((and3I (forall v12 : set, (((In v12) v1) -> ((In (v3 v12)) v2)))) (forall v13 : set, (((In v13) v1) -> (forall v14 : set, (((In v14) v1) -> ((((eq set) (v3 v13)) (v3 v14)) -> (((eq set) v13) v14))))))) (forall v15 : set, (((In v15) v2) -> ((ex set) (fun v16 : set => ((and ((In v16) v1)) (((eq set) (v3 v16)) v15))))))) (fun v17 : set => (fun v18 : ((In v17) v1) => ((v4 v17) v18)))) (fun v19 : set => (fun v20 : ((In v19) v1) => (fun v21 : set => (fun v22 : ((In v21) v1) => (fun v23 : (((eq set) (v3 v19)) (v3 v21)) => (((((v6 v19) v20) v21) v22) v23))))))) (fun v24 : set => (fun v25 : ((In v24) v2) => ((v9 v24) v25))))))))))
```

## bijE (#197)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1721 : set, (forall x1722 : set, (forall x1723 : (set -> set), ((((bij x1721) x1722) x1723) -> (forall x1724 : Prop, (((forall x1725 : set, (((In x1725) x1721) -> ((In (x1723 x1725)) x1722))) -> ((forall x1726 : set, (((In x1726) x1721) -> (forall x1727 : set, (((In x1727) x1721) -> ((((eq set) (x1723 x1726)) (x1723 x1727)) -> (((eq set) x1726) x1727)))))) -> ((forall x1728 : set, (((In x1728) x1722) -> ((ex set) (fun x1729 : set => ((and ((In x1729) x1721)) (((eq set) (x1723 x1729)) x1728)))))) -> x1724))) -> x1724))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set set)) (λ (: _b3 (bij _b0 _b1 _b2)) (λ (: _b4 Prop) (λ (: _b5 (-> (∀ (: _b5 set) (-> (In _b5 _b0) (In (_b2 _b5) _b1))) (-> (∀ (: _b6 set) (-> (In _b6 _b0) (∀ (: _b8 set) (-> (In _b8 _b0) (-> (eq set (_b2 _b6) (_b2 _b8)) (eq set _b6 _b8)))))) (-> (∀ (: _b7 set) (-> (In _b7 _b1) (ex set (λ (: _b9 set) (meg_and (In _b9 _b0) (eq set (_b2 _b9) _b7)))))) _b4)))) (_b5 (λ (: _b6 set) (λ (: _b7 (In _b6 _b0)) (andEL (∀ (: _b8 set) (-> (In _b8 _b0) (In (_b2 _b8) _b1))) (∀ (: _b8 set) (-> (In _b8 _b0) (∀ (: _b10 set) (-> (In _b10 _b0) (-> (eq set (_b2 _b8) (_b2 _b10)) (eq set _b8 _b10)))))) (andEL (meg_and (∀ (: _b8 set) (-> (In _b8 _b0) (In (_b2 _b8) _b1))) (∀ (: _b8 set) (-> (In _b8 _b0) (∀ (: _b10 set) (-> (In _b10 _b0) (-> (eq set (_b2 _b8) (_b2 _b10)) (eq set _b8 _b10))))))) (∀ (: _b8 set) (-> (In _b8 _b1) (ex set (λ (: _b10 set) (meg_and (In _b10 _b0) (eq set (_b2 _b10) _b8)))))) _b3) _b6 _b7))) (λ (: _b6 set) (λ (: _b7 (In _b6 _b0)) (λ (: _b8 set) (λ (: _b9 (In _b8 _b0)) (λ (: _b10 (eq set (_b2 _b6) (_b2 _b8))) (andER (∀ (: _b11 set) (-> (In _b11 _b0) (In (_b2 _b11) _b1))) (∀ (: _b11 set) (-> (In _b11 _b0) (∀ (: _b13 set) (-> (In _b13 _b0) (-> (eq set (_b2 _b11) (_b2 _b13)) (eq set _b11 _b13)))))) (andEL (meg_and (∀ (: _b11 set) (-> (In _b11 _b0) (In (_b2 _b11) _b1))) (∀ (: _b11 set) (-> (In _b11 _b0) (∀ (: _b13 set) (-> (In _b13 _b0) (-> (eq set (_b2 _b11) (_b2 _b13)) (eq set _b11 _b13))))))) (∀ (: _b11 set) (-> (In _b11 _b1) (ex set (λ (: _b13 set) (meg_and (In _b13 _b0) (eq set (_b2 _b13) _b11)))))) _b3) _b6 _b7 _b8 _b9 _b10)))))) (λ (: _b6 set) (λ (: _b7 (In _b6 _b1)) (andER (meg_and (∀ (: _b8 set) (-> (In _b8 _b0) (In (_b2 _b8) _b1))) (∀ (: _b8 set) (-> (In _b8 _b0) (∀ (: _b10 set) (-> (In _b10 _b0) (-> (eq set (_b2 _b8) (_b2 _b10)) (eq set _b8 _b10))))))) (∀ (: _b8 set) (-> (In _b8 _b1) (ex set (λ (: _b10 set) (meg_and (In _b10 _b0) (eq set (_b2 _b10) _b8)))))) _b3 _b6 _b7))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> set) => (fun v4 : (((bij v1) v2) v3) => (fun v5 : Prop => (fun v6 : ((forall v7 : set, (((In v7) v1) -> ((In (v3 v7)) v2))) -> ((forall v8 : set, (((In v8) v1) -> (forall v9 : set, (((In v9) v1) -> ((((eq set) (v3 v8)) (v3 v9)) -> (((eq set) v8) v9)))))) -> ((forall v10 : set, (((In v10) v2) -> ((ex set) (fun v11 : set => ((and ((In v11) v1)) (((eq set) (v3 v11)) v10)))))) -> v5))) => (((v6 (fun v12 : set => (fun v13 : ((In v12) v1) => (((((andEL (forall v14 : set, (((In v14) v1) -> ((In (v3 v14)) v2)))) (forall v15 : set, (((In v15) v1) -> (forall v16 : set, (((In v16) v1) -> ((((eq set) (v3 v15)) (v3 v16)) -> (((eq set) v15) v16))))))) (((andEL ((and (forall v17 : set, (((In v17) v1) -> ((In (v3 v17)) v2)))) (forall v18 : set, (((In v18) v1) -> (forall v19 : set, (((In v19) v1) -> ((((eq set) (v3 v18)) (v3 v19)) -> (((eq set) v18) v19)))))))) (forall v20 : set, (((In v20) v2) -> ((ex set) (fun v21 : set => ((and ((In v21) v1)) (((eq set) (v3 v21)) v20))))))) v4)) v12) v13)))) (fun v22 : set => (fun v23 : ((In v22) v1) => (fun v24 : set => (fun v25 : ((In v24) v1) => (fun v26 : (((eq set) (v3 v22)) (v3 v24)) => ((((((((andER (forall v27 : set, (((In v27) v1) -> ((In (v3 v27)) v2)))) (forall v28 : set, (((In v28) v1) -> (forall v29 : set, (((In v29) v1) -> ((((eq set) (v3 v28)) (v3 v29)) -> (((eq set) v28) v29))))))) (((andEL ((and (forall v30 : set, (((In v30) v1) -> ((In (v3 v30)) v2)))) (forall v31 : set, (((In v31) v1) -> (forall v32 : set, (((In v32) v1) -> ((((eq set) (v3 v31)) (v3 v32)) -> (((eq set) v31) v32)))))))) (forall v33 : set, (((In v33) v2) -> ((ex set) (fun v34 : set => ((and ((In v34) v1)) (((eq set) (v3 v34)) v33))))))) v4)) v22) v23) v24) v25) v26))))))) (fun v35 : set => (fun v36 : ((In v35) v2) => (((((andER ((and (forall v37 : set, (((In v37) v1) -> ((In (v3 v37)) v2)))) (forall v38 : set, (((In v38) v1) -> (forall v39 : set, (((In v39) v1) -> ((((eq set) (v3 v38)) (v3 v39)) -> (((eq set) v38) v39)))))))) (forall v40 : set, (((In v40) v2) -> ((ex set) (fun v41 : set => ((and ((In v41) v1)) (((eq set) (v3 v41)) v40))))))) v4) v35) v36))))))))))
```

## bij_inj (#198)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1755 : set, (forall x1756 : set, (forall x1757 : (set -> set), ((((bij x1755) x1756) x1757) -> (((inj x1755) x1756) x1757)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set set)) (λ (: _b3 (bij _b0 _b1 _b2)) (bijE _b0 _b1 _b2 _b3 (inj _b0 _b1 _b2) (λ (: _b4 (∀ (: _b4 set) (-> (In _b4 _b0) (In (_b2 _b4) _b1)))) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 _b0) (∀ (: _b7 set) (-> (In _b7 _b0) (-> (eq set (_b2 _b5) (_b2 _b7)) (eq set _b5 _b7))))))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b1) (ex set (λ (: _b8 set) (meg_and (In _b8 _b0) (eq set (_b2 _b8) _b6))))))) (andEL (meg_and (∀ (: _b7 set) (-> (In _b7 _b0) (In (_b2 _b7) _b1))) (∀ (: _b7 set) (-> (In _b7 _b0) (∀ (: _b9 set) (-> (In _b9 _b0) (-> (eq set (_b2 _b7) (_b2 _b9)) (eq set _b7 _b9))))))) (∀ (: _b7 set) (-> (In _b7 _b1) (ex set (λ (: _b9 set) (meg_and (In _b9 _b0) (eq set (_b2 _b9) _b7)))))) _b3)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> set) => (fun v4 : (((bij v1) v2) v3) => ((((((bijE v1) v2) v3) v4) (((inj v1) v2) v3)) (fun v5 : (forall v6 : set, (((In v6) v1) -> ((In (v3 v6)) v2))) => (fun v7 : (forall v8 : set, (((In v8) v1) -> (forall v9 : set, (((In v9) v1) -> ((((eq set) (v3 v8)) (v3 v9)) -> (((eq set) v8) v9)))))) => (fun v10 : (forall v11 : set, (((In v11) v2) -> ((ex set) (fun v12 : set => ((and ((In v12) v1)) (((eq set) (v3 v12)) v11)))))) => (((andEL ((and (forall v13 : set, (((In v13) v1) -> ((In (v3 v13)) v2)))) (forall v14 : set, (((In v14) v1) -> (forall v15 : set, (((In v15) v1) -> ((((eq set) (v3 v14)) (v3 v15)) -> (((eq set) v14) v15)))))))) (forall v16 : set, (((In v16) v2) -> ((ex set) (fun v17 : set => ((and ((In v17) v1)) (((eq set) (v3 v17)) v16))))))) v4)))))))))
```

## bij_surj (#201)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1865 : set, (forall x1866 : set, (forall x1867 : (set -> set), ((((bij x1865) x1866) x1867) -> (((surj x1865) x1866) x1867)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set set)) (λ (: _b3 (bij _b0 _b1 _b2)) (andI (∀ (: _b4 set) (-> (In _b4 _b0) (In (_b2 _b4) _b1))) (∀ (: _b4 set) (-> (In _b4 _b1) (ex set (λ (: _b6 set) (meg_and (In _b6 _b0) (eq set (_b2 _b6) _b4)))))) (λ (: _b4 set) (λ (: _b5 (In _b4 _b0)) (andEL (∀ (: _b6 set) (-> (In _b6 _b0) (In (_b2 _b6) _b1))) (∀ (: _b6 set) (-> (In _b6 _b0) (∀ (: _b8 set) (-> (In _b8 _b0) (-> (eq set (_b2 _b6) (_b2 _b8)) (eq set _b6 _b8)))))) (andEL (meg_and (∀ (: _b6 set) (-> (In _b6 _b0) (In (_b2 _b6) _b1))) (∀ (: _b6 set) (-> (In _b6 _b0) (∀ (: _b8 set) (-> (In _b8 _b0) (-> (eq set (_b2 _b6) (_b2 _b8)) (eq set _b6 _b8))))))) (∀ (: _b6 set) (-> (In _b6 _b1) (ex set (λ (: _b8 set) (meg_and (In _b8 _b0) (eq set (_b2 _b8) _b6)))))) _b3) _b4 _b5))) (λ (: _b4 set) (λ (: _b5 (In _b4 _b1)) (andER (meg_and (∀ (: _b6 set) (-> (In _b6 _b0) (In (_b2 _b6) _b1))) (∀ (: _b6 set) (-> (In _b6 _b0) (∀ (: _b8 set) (-> (In _b8 _b0) (-> (eq set (_b2 _b6) (_b2 _b8)) (eq set _b6 _b8))))))) (∀ (: _b6 set) (-> (In _b6 _b1) (ex set (λ (: _b8 set) (meg_and (In _b8 _b0) (eq set (_b2 _b8) _b6)))))) _b3 _b4 _b5))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> set) => (fun v4 : (((bij v1) v2) v3) => ((((andI (forall v5 : set, (((In v5) v1) -> ((In (v3 v5)) v2)))) (forall v6 : set, (((In v6) v2) -> ((ex set) (fun v7 : set => ((and ((In v7) v1)) (((eq set) (v3 v7)) v6))))))) (fun v8 : set => (fun v9 : ((In v8) v1) => (((((andEL (forall v10 : set, (((In v10) v1) -> ((In (v3 v10)) v2)))) (forall v11 : set, (((In v11) v1) -> (forall v12 : set, (((In v12) v1) -> ((((eq set) (v3 v11)) (v3 v12)) -> (((eq set) v11) v12))))))) (((andEL ((and (forall v13 : set, (((In v13) v1) -> ((In (v3 v13)) v2)))) (forall v14 : set, (((In v14) v1) -> (forall v15 : set, (((In v15) v1) -> ((((eq set) (v3 v14)) (v3 v15)) -> (((eq set) v14) v15)))))))) (forall v16 : set, (((In v16) v2) -> ((ex set) (fun v17 : set => ((and ((In v17) v1)) (((eq set) (v3 v17)) v16))))))) v4)) v8) v9)))) (fun v18 : set => (fun v19 : ((In v18) v2) => (((((andER ((and (forall v20 : set, (((In v20) v1) -> ((In (v3 v20)) v2)))) (forall v21 : set, (((In v21) v1) -> (forall v22 : set, (((In v22) v1) -> ((((eq set) (v3 v21)) (v3 v22)) -> (((eq set) v21) v22)))))))) (forall v23 : set, (((In v23) v2) -> ((ex set) (fun v24 : set => ((and ((In v24) v1)) (((eq set) (v3 v24)) v23))))))) v4) v18) v19))))))))
```

## equip_atleastp (#210)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x2061 : set, (forall x2062 : set, (((equip x2061) x2062) -> ((atleastp x2061) x2062))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (equip _b0 _b1)) (_b2 (atleastp _b0 _b1) (λ (: _b3 (-> set set)) (λ (: _b4 ((λ (: _b4 (-> set set)) (bij _b0 _b1 _b4)) _b3)) (λ (: _b5 Prop) (λ (: _b6 (∀ (: _b6 (-> set set)) (-> ((λ (: _b7 (-> set set)) (inj _b0 _b1 _b7)) _b6) _b5))) (_b6 _b3 (andEL (meg_and (∀ (: _b7 set) (-> (In _b7 _b0) (In (_b3 _b7) _b1))) (∀ (: _b7 set) (-> (In _b7 _b0) (∀ (: _b9 set) (-> (In _b9 _b0) (-> (eq set (_b3 _b7) (_b3 _b9)) (eq set _b7 _b9))))))) (∀ (: _b7 set) (-> (In _b7 _b1) (ex set (λ (: _b9 set) (meg_and (In _b9 _b0) (eq set (_b3 _b9) _b7)))))) _b4))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((equip v1) v2) => ((v3 ((atleastp v1) v2)) (fun v4 : (set -> set) => (fun v5 : ((fun v6 : (set -> set) => (((bij v1) v2) v6)) v4) => (fun v7 : Prop => (fun v8 : (forall v9 : (set -> set), (((fun v10 : (set -> set) => (((inj v1) v2) v10)) v9) -> v7)) => ((v8 v4) (((andEL ((and (forall v11 : set, (((In v11) v1) -> ((In (v4 v11)) v2)))) (forall v12 : set, (((In v12) v1) -> (forall v13 : set, (((In v13) v1) -> ((((eq set) (v4 v12)) (v4 v13)) -> (((eq set) v12) v13)))))))) (forall v14 : set, (((In v14) v2) -> ((ex set) (fun v15 : set => ((and ((In v15) v1)) (((eq set) (v4 v15)) v14))))))) v5))))))))))
```

## equip_ref (#211)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x2071 : set, ((equip x2071) x2071))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 Prop) (λ (: _b2 (∀ (: _b2 (-> set set)) (-> ((λ (: _b3 (-> set set)) (bij _b0 _b0 _b3)) _b2) _b1))) (_b2 (λ (: _b3 set) _b3) (bij_id _b0)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : Prop => (fun v3 : (forall v4 : (set -> set), (((fun v5 : (set -> set) => (((bij v1) v1) v5)) v4) -> v2)) => ((v3 (fun v6 : set => v6)) (bij_id v1)))))
```

## equip_sym (#212)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x2077 : set, (forall x2078 : set, (((equip x2077) x2078) -> ((equip x2078) x2077))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (equip _b0 _b1)) (_b2 (equip _b1 _b0) (λ (: _b3 (-> set set)) (λ (: _b4 ((λ (: _b4 (-> set set)) (bij _b0 _b1 _b4)) _b3)) (λ (: _b5 Prop) (λ (: _b6 (∀ (: _b6 (-> set set)) (-> ((λ (: _b7 (-> set set)) (bij _b1 _b0 _b7)) _b6) _b5))) (_b6 (inv _b0 _b3) (bij_inv _b0 _b1 _b3 _b4))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((equip v1) v2) => ((v3 ((equip v2) v1)) (fun v4 : (set -> set) => (fun v5 : ((fun v6 : (set -> set) => (((bij v1) v2) v6)) v4) => (fun v7 : Prop => (fun v8 : (forall v9 : (set -> set), (((fun v10 : (set -> set) => (((bij v2) v1) v10)) v9) -> v7)) => ((v8 ((inv v1) v4)) ((((bij_inv v1) v2) v4) v5))))))))))
```

## cases_1 (#226)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x2925 : set, (((In x2925) (ordsucc Empty)) -> (forall x2926 : (set -> Prop), ((x2926 Empty) -> (x2926 x2925)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 (ordsucc meg_Empty))) (λ (: _b2 (-> set Prop)) (λ (: _b3 (_b2 meg_Empty)) (ordsuccE meg_Empty _b0 _b1 (_b2 _b0) (λ (: _b4 (In _b0 meg_Empty)) (EmptyE _b0 _b4 (_b2 _b0))) (λ (: _b4 (eq set _b0 meg_Empty)) (_b4 (λ (: _b5 set) (λ (: _b6 set) (_b2 _b6))) _b3)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) (ordsucc Empty)) => (fun v3 : (set -> Prop) => (fun v4 : (v3 Empty) => ((((((ordsuccE Empty) v1) v2) (v3 v1)) (fun v5 : ((In v1) Empty) => (((EmptyE v1) v5) (v3 v1)))) (fun v6 : (((eq set) v1) Empty) => ((v6 (fun v7 : set => (fun v8 : set => (v3 v8)))) v4)))))))
```

## neq_0_1 (#228)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((neq set) Empty) (ordsucc Empty))
```
Proof (MeTTa):
```
(neq_0_ordsucc meg_Empty)
```
Proof (Lean):
```lean
exact (neq_0_ordsucc Empty)
```

## neq_1_0 (#229)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((neq set) (ordsucc Empty)) Empty)
```
Proof (MeTTa):
```
(neq_ordsucc_0 meg_Empty)
```
Proof (Lean):
```lean
exact (neq_ordsucc_0 Empty)
```

## neq_0_2 (#230)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((neq set) Empty) (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(neq_0_ordsucc (ordsucc meg_Empty))
```
Proof (Lean):
```lean
exact (neq_0_ordsucc (ordsucc Empty))
```

## neq_2_0 (#231)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((neq set) (ordsucc (ordsucc Empty))) Empty)
```
Proof (MeTTa):
```
(neq_ordsucc_0 (ordsucc meg_Empty))
```
Proof (Lean):
```lean
exact (neq_ordsucc_0 (ordsucc Empty))
```

## ordinal_TransSet (#233)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x2948 : set, ((ordinal x2948) -> (TransSet x2948)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ordinal _b0)) (andEL (TransSet _b0) (∀ (: _b2 set) (-> (In _b2 _b0) (TransSet _b2))) _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ordinal v1) => (((andEL (TransSet v1)) (forall v3 : set, (((In v3) v1) -> (TransSet v3)))) v2)))
```

## ordinal_Empty (#234)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (ordinal Empty)
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 (-> (TransSet meg_Empty) (-> (∀ (: _b2 set) (-> (In _b2 meg_Empty) (TransSet _b2))) _b0))) (_b1 (λ (: _b2 set) (λ (: _b3 (In _b2 meg_Empty)) (λ (: _b4 set) (λ (: _b5 (In _b4 _b2)) (EmptyE _b2 _b3 (In _b4 meg_Empty)))))) (λ (: _b2 set) (λ (: _b3 (In _b2 meg_Empty)) (λ (: _b4 set) (λ (: _b5 (In _b4 _b2)) (λ (: _b6 set) (λ (: _b7 (In _b6 _b4)) (EmptyE _b2 _b3 (In _b6 _b2)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : ((TransSet Empty) -> ((forall v3 : set, (((In v3) Empty) -> (TransSet v3))) -> v1)) => ((v2 (fun v4 : set => (fun v5 : ((In v4) Empty) => (fun v6 : set => (fun v7 : ((In v6) v4) => (((EmptyE v4) v5) ((In v6) Empty))))))) (fun v8 : set => (fun v9 : ((In v8) Empty) => (fun v10 : set => (fun v11 : ((In v10) v8) => (fun v12 : set => (fun v13 : ((In v12) v10) => (((EmptyE v8) v9) ((In v12) v8)))))))))))
```

## ordinal_Hered (#235)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x2957 : set, ((ordinal x2957) -> (forall x2958 : set, (((In x2958) x2957) -> (ordinal x2958)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ordinal _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (andI (TransSet _b2) (∀ (: _b4 set) (-> (In _b4 _b2) (TransSet _b4))) (andER (TransSet _b0) (∀ (: _b4 set) (-> (In _b4 _b0) (TransSet _b4))) _b1 _b2 _b3) (λ (: _b4 set) (λ (: _b5 (In _b4 _b2)) (andER (TransSet _b0) (∀ (: _b6 set) (-> (In _b6 _b0) (TransSet _b6))) _b1 _b4 (andEL (TransSet _b0) (∀ (: _b6 set) (-> (In _b6 _b0) (TransSet _b6))) _b1 _b2 _b3 _b4 _b5)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ordinal v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => ((((andI (TransSet v3)) (forall v5 : set, (((In v5) v3) -> (TransSet v5)))) (((((andER (TransSet v1)) (forall v6 : set, (((In v6) v1) -> (TransSet v6)))) v2) v3) v4)) (fun v7 : set => (fun v8 : ((In v7) v3) => (((((andER (TransSet v1)) (forall v9 : set, (((In v9) v1) -> (TransSet v9)))) v2) v7) (((((((andEL (TransSet v1)) (forall v10 : set, (((In v10) v1) -> (TransSet v10)))) v2) v3) v4) v7) v8)))))))))
```

## TransSet_ordsucc (#236)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x2972 : set, ((TransSet x2972) -> (TransSet (ordsucc x2972))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (TransSet _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 (ordsucc _b0))) (ordsuccE _b0 _b2 _b3 (Subq _b2 (ordsucc _b0)) (λ (: _b4 (In _b2 _b0)) (λ (: _b5 set) (λ (: _b6 (In _b5 _b2)) (ordsuccI1 _b0 _b5 (_b1 _b2 _b4 _b5 _b6))))) (λ (: _b4 (eq set _b2 _b0)) (λ (: _b5 set) (λ (: _b6 (In _b5 _b2)) (_b4 (λ (: _b7 set) (λ (: _b8 set) (In _b5 (ordsucc _b7)))) (ordsuccI1 _b2 _b5 _b6))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (TransSet v1) => (fun v3 : set => (fun v4 : ((In v3) (ordsucc v1)) => ((((((ordsuccE v1) v3) v4) ((Subq v3) (ordsucc v1))) (fun v5 : ((In v3) v1) => (fun v6 : set => (fun v7 : ((In v6) v3) => (((ordsuccI1 v1) v6) ((((v2 v3) v5) v6) v7)))))) (fun v8 : (((eq set) v3) v1) => (fun v9 : set => (fun v10 : ((In v9) v3) => ((v8 (fun v11 : set => (fun v12 : set => ((In v9) (ordsucc v11))))) (((ordsuccI1 v3) v9) v10))))))))))
```

## nat_p_ordinal (#238)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x2997 : set, ((nat_p x2997) -> (ordinal x2997)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (nat_p _b0)) (nat_ind ordinal ordinal_Empty (λ (: _b2 set) (λ (: _b3 (nat_p _b2)) (λ (: _b4 (ordinal _b2)) (ordinal_ordsucc _b2 _b4)))) _b0 _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (nat_p v1) => (((((nat_ind ordinal) ordinal_Empty) (fun v3 : set => (fun v4 : (nat_p v3) => (fun v5 : (ordinal v3) => ((ordinal_ordsucc v3) v5))))) v1) v2)))
```

## ordinal_1 (#239)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (ordinal (ordsucc Empty))
```
Proof (MeTTa):
```
(ordinal_ordsucc meg_Empty ordinal_Empty)
```
Proof (Lean):
```lean
exact ((ordinal_ordsucc Empty) ordinal_Empty)
```

## ordinal_2 (#240)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (ordinal (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(ordinal_ordsucc (ordsucc meg_Empty) ordinal_1)
```
Proof (Lean):
```lean
exact ((ordinal_ordsucc (ordsucc Empty)) ordinal_1)
```

## TransSet_ordsucc_In_Subq (#241)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3002 : set, ((TransSet x3002) -> (forall x3003 : set, (((In x3003) x3002) -> ((Subq (ordsucc x3003)) x3002)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (TransSet _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 set) (λ (: _b5 (In _b4 (ordsucc _b2))) (ordsuccE _b2 _b4 _b5 (In _b4 _b0) (λ (: _b6 (In _b4 _b2)) (_b1 _b2 _b3 _b4 _b6)) (λ (: _b6 (eq set _b4 _b2)) (_b6 (λ (: _b7 set) (λ (: _b8 set) (In _b8 _b0))) _b3)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (TransSet v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => (fun v5 : set => (fun v6 : ((In v5) (ordsucc v3)) => ((((((ordsuccE v3) v5) v6) ((In v5) v1)) (fun v7 : ((In v5) v3) => ((((v2 v3) v4) v5) v7))) (fun v8 : (((eq set) v5) v3) => ((v8 (fun v9 : set => (fun v10 : set => ((In v10) v1)))) v4)))))))))
```

## ordinal_ordsucc_In_Subq (#242)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3014 : set, ((ordinal x3014) -> (forall x3015 : set, (((In x3015) x3014) -> ((Subq (ordsucc x3015)) x3014)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ordinal _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (TransSet_ordsucc_In_Subq _b0 (andEL (TransSet _b0) (∀ (: _b4 set) (-> (In _b4 _b0) (TransSet _b4))) _b1) _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ordinal v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => ((((TransSet_ordsucc_In_Subq v1) (((andEL (TransSet v1)) (forall v5 : set, (((In v5) v1) -> (TransSet v5)))) v2)) v3) v4)))))
```

## ordinal_trichotomy_or_impred (#244)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3052 : set, (forall x3053 : set, ((ordinal x3052) -> ((ordinal x3053) -> (forall x3054 : Prop, ((((In x3052) x3053) -> x3054) -> (((((eq set) x3052) x3053) -> x3054) -> ((((In x3053) x3052) -> x3054) -> x3054))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (ordinal _b0)) (λ (: _b3 (ordinal _b1)) (λ (: _b4 Prop) (λ (: _b5 (-> (In _b0 _b1) _b4)) (λ (: _b6 (-> (eq set _b0 _b1) _b4)) (λ (: _b7 (-> (In _b1 _b0) _b4)) (or3E (In _b0 _b1) (eq set _b0 _b1) (In _b1 _b0) (ordinal_trichotomy_or _b0 _b1 _b2 _b3) _b4 (λ (: _b8 (In _b0 _b1)) (_b5 _b8)) (λ (: _b8 (eq set _b0 _b1)) (_b6 _b8)) (λ (: _b8 (In _b1 _b0)) (_b7 _b8)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (ordinal v1) => (fun v4 : (ordinal v2) => (fun v5 : Prop => (fun v6 : (((In v1) v2) -> v5) => (fun v7 : ((((eq set) v1) v2) -> v5) => (fun v8 : (((In v2) v1) -> v5) => ((((((((or3E ((In v1) v2)) (((eq set) v1) v2)) ((In v2) v1)) ((((ordinal_trichotomy_or v1) v2) v3) v4)) v5) (fun v9 : ((In v1) v2) => (v6 v9))) (fun v10 : (((eq set) v1) v2) => (v7 v10))) (fun v11 : ((In v2) v1) => (v8 v11)))))))))))
```

## TransSet_In_ordsucc_Subq (#256)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3283 : set, (forall x3284 : set, ((TransSet x3284) -> (((In x3283) (ordsucc x3284)) -> ((Subq x3283) x3284)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (TransSet _b1)) (λ (: _b3 (In _b0 (ordsucc _b1))) (ordsuccE _b1 _b0 _b3 (Subq _b0 _b1) (λ (: _b4 (In _b0 _b1)) (_b2 _b0 _b4)) (λ (: _b4 (eq set _b0 _b1)) (λ (: _b5 set) (λ (: _b6 (In _b5 _b0)) (_b4 (λ (: _b7 set) (λ (: _b8 set) (In _b5 _b7))) _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (TransSet v2) => (fun v4 : ((In v1) (ordsucc v2)) => ((((((ordsuccE v2) v1) v4) ((Subq v1) v2)) (fun v5 : ((In v1) v2) => ((v3 v1) v5))) (fun v6 : (((eq set) v1) v2) => (fun v7 : set => (fun v8 : ((In v7) v1) => ((v6 (fun v9 : set => (fun v10 : set => ((In v7) v9)))) v8)))))))))
```

## exandE_i (#257)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3293 : (set -> Prop), (forall x3294 : (set -> Prop), (((ex set) (fun x3295 : set => ((and (x3293 x3295)) (x3294 x3295)))) -> (forall x3296 : Prop, ((forall x3297 : set, ((x3293 x3297) -> ((x3294 x3297) -> x3296))) -> x3296)))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set Prop)) (λ (: _b1 (-> set Prop)) (λ (: _b2 (ex set (λ (: _b2 set) (meg_and (_b0 _b2) (_b1 _b2))))) (λ (: _b3 Prop) (λ (: _b4 (∀ (: _b4 set) (-> (_b0 _b4) (-> (_b1 _b4) _b3)))) (_b2 _b3 (λ (: _b5 set) (λ (: _b6 ((λ (: _b6 set) (meg_and (_b0 _b6) (_b1 _b6))) _b5)) (_b4 _b5 (andEL (_b0 _b5) (_b1 _b5) _b6) (andER (_b0 _b5) (_b1 _b5) _b6))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> Prop) => (fun v2 : (set -> Prop) => (fun v3 : ((ex set) (fun v4 : set => ((and (v1 v4)) (v2 v4)))) => (fun v5 : Prop => (fun v6 : (forall v7 : set, ((v1 v7) -> ((v2 v7) -> v5))) => ((v3 v5) (fun v8 : set => (fun v9 : ((fun v10 : set => ((and (v1 v10)) (v2 v10))) v8) => (((v6 v8) (((andEL (v1 v8)) (v2 v8)) v9)) (((andER (v1 v8)) (v2 v8)) v9))))))))))
```

## exandE_ii (#258)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3308 : ((set -> set) -> Prop), (forall x3309 : ((set -> set) -> Prop), (((ex (set -> set)) (fun x3310 : (set -> set) => ((and (x3308 x3310)) (x3309 x3310)))) -> (forall x3311 : Prop, ((forall x3312 : (set -> set), ((x3308 x3312) -> ((x3309 x3312) -> x3311))) -> x3311)))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> (-> set set) Prop)) (λ (: _b1 (-> (-> set set) Prop)) (λ (: _b2 (ex (-> set set) (λ (: _b2 (-> set set)) (meg_and (_b0 _b2) (_b1 _b2))))) (λ (: _b3 Prop) (λ (: _b4 (∀ (: _b4 (-> set set)) (-> (_b0 _b4) (-> (_b1 _b4) _b3)))) (_b2 _b3 (λ (: _b5 (-> set set)) (λ (: _b6 ((λ (: _b6 (-> set set)) (meg_and (_b0 _b6) (_b1 _b6))) _b5)) (_b4 _b5 (andEL (_b0 _b5) (_b1 _b5) _b6) (andER (_b0 _b5) (_b1 _b5) _b6))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : ((set -> set) -> Prop) => (fun v2 : ((set -> set) -> Prop) => (fun v3 : ((ex (set -> set)) (fun v4 : (set -> set) => ((and (v1 v4)) (v2 v4)))) => (fun v5 : Prop => (fun v6 : (forall v7 : (set -> set), ((v1 v7) -> ((v2 v7) -> v5))) => ((v3 v5) (fun v8 : (set -> set) => (fun v9 : ((fun v10 : (set -> set) => ((and (v1 v10)) (v2 v10))) v8) => (((v6 v8) (((andEL (v1 v8)) (v2 v8)) v9)) (((andER (v1 v8)) (v2 v8)) v9))))))))))
```

## exandE_iii (#259)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3325 : ((set -> (set -> set)) -> Prop), (forall x3326 : ((set -> (set -> set)) -> Prop), (((ex (set -> (set -> set))) (fun x3327 : (set -> (set -> set)) => ((and (x3325 x3327)) (x3326 x3327)))) -> (forall x3328 : Prop, ((forall x3329 : (set -> (set -> set)), ((x3325 x3329) -> ((x3326 x3329) -> x3328))) -> x3328)))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> (-> set (-> set set)) Prop)) (λ (: _b1 (-> (-> set (-> set set)) Prop)) (λ (: _b2 (ex (-> set (-> set set)) (λ (: _b2 (-> set (-> set set))) (meg_and (_b0 _b2) (_b1 _b2))))) (λ (: _b3 Prop) (λ (: _b4 (∀ (: _b4 (-> set (-> set set))) (-> (_b0 _b4) (-> (_b1 _b4) _b3)))) (_b2 _b3 (λ (: _b5 (-> set (-> set set))) (λ (: _b6 ((λ (: _b6 (-> set (-> set set))) (meg_and (_b0 _b6) (_b1 _b6))) _b5)) (_b4 _b5 (andEL (_b0 _b5) (_b1 _b5) _b6) (andER (_b0 _b5) (_b1 _b5) _b6))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : ((set -> (set -> set)) -> Prop) => (fun v2 : ((set -> (set -> set)) -> Prop) => (fun v3 : ((ex (set -> (set -> set))) (fun v4 : (set -> (set -> set)) => ((and (v1 v4)) (v2 v4)))) => (fun v5 : Prop => (fun v6 : (forall v7 : (set -> (set -> set)), ((v1 v7) -> ((v2 v7) -> v5))) => ((v3 v5) (fun v8 : (set -> (set -> set)) => (fun v9 : ((fun v10 : (set -> (set -> set)) => ((and (v1 v10)) (v2 v10))) v8) => (((v6 v8) (((andEL (v1 v8)) (v2 v8)) v9)) (((andER (v1 v8)) (v2 v8)) v9))))))))))
```

## exandE_iiii (#260)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3342 : ((set -> (set -> (set -> set))) -> Prop), (forall x3343 : ((set -> (set -> (set -> set))) -> Prop), (((ex (set -> (set -> (set -> set)))) (fun x3344 : (set -> (set -> (set -> set))) => ((and (x3342 x3344)) (x3343 x3344)))) -> (forall x3345 : Prop, ((forall x3346 : (set -> (set -> (set -> set))), ((x3342 x3346) -> ((x3343 x3346) -> x3345))) -> x3345)))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> (-> set (-> set (-> set set))) Prop)) (λ (: _b1 (-> (-> set (-> set (-> set set))) Prop)) (λ (: _b2 (ex (-> set (-> set (-> set set))) (λ (: _b2 (-> set (-> set (-> set set)))) (meg_and (_b0 _b2) (_b1 _b2))))) (λ (: _b3 Prop) (λ (: _b4 (∀ (: _b4 (-> set (-> set (-> set set)))) (-> (_b0 _b4) (-> (_b1 _b4) _b3)))) (_b2 _b3 (λ (: _b5 (-> set (-> set (-> set set)))) (λ (: _b6 ((λ (: _b6 (-> set (-> set (-> set set)))) (meg_and (_b0 _b6) (_b1 _b6))) _b5)) (_b4 _b5 (andEL (_b0 _b5) (_b1 _b5) _b6) (andER (_b0 _b5) (_b1 _b5) _b6))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : ((set -> (set -> (set -> set))) -> Prop) => (fun v2 : ((set -> (set -> (set -> set))) -> Prop) => (fun v3 : ((ex (set -> (set -> (set -> set)))) (fun v4 : (set -> (set -> (set -> set))) => ((and (v1 v4)) (v2 v4)))) => (fun v5 : Prop => (fun v6 : (forall v7 : (set -> (set -> (set -> set))), ((v1 v7) -> ((v2 v7) -> v5))) => ((v3 v5) (fun v8 : (set -> (set -> (set -> set))) => (fun v9 : ((fun v10 : (set -> (set -> (set -> set))) => ((and (v1 v10)) (v2 v10))) v8) => (((v6 v8) (((andEL (v1 v8)) (v2 v8)) v9)) (((andER (v1 v8)) (v2 v8)) v9))))))))))
```

## In_rec_i_G_c (#275)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3502 : (set -> ((set -> set) -> set)), (forall x3503 : set, (forall x3504 : (set -> set), ((forall x3505 : set, (((In x3505) x3503) -> (((In_rec_i_G x3502) x3505) (x3504 x3505)))) -> (((In_rec_i_G x3502) x3503) ((x3502 x3503) x3504))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set (-> (-> set set) set))) (λ (: _b1 set) (λ (: _b2 (-> set set)) (λ (: _b3 (∀ (: _b3 set) (-> (In _b3 _b1) (In_rec_i_G _b0 _b3 (_b2 _b3))))) (λ (: _b4 (-> set (-> set Prop))) (λ (: _b5 (∀ (: _b5 set) (∀ (: _b6 (-> set set)) (-> (∀ (: _b7 set) (-> (In _b7 _b5) (_b4 _b7 (_b6 _b7)))) (_b4 _b5 (_b0 _b5 _b6)))))) (_b5 _b1 _b2 (λ (: _b6 set) (λ (: _b7 (In _b6 _b1)) (_b3 _b6 _b7 _b4 (λ (: _b8 set) (λ (: _b9 (-> set set)) (λ (: _b10 (∀ (: _b10 set) (-> (In _b10 _b8) (_b4 _b10 (_b9 _b10))))) (_b5 _b8 _b9 (λ (: _b11 set) (λ (: _b12 (In _b11 _b8)) (_b10 _b11 _b12)))))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> ((set -> set) -> set)) => (fun v2 : set => (fun v3 : (set -> set) => (fun v4 : (forall v5 : set, (((In v5) v2) -> (((In_rec_i_G v1) v5) (v3 v5)))) => (fun v6 : (set -> (set -> Prop)) => (fun v7 : (forall v8 : set, (forall v9 : (set -> set), ((forall v10 : set, (((In v10) v8) -> ((v6 v10) (v9 v10)))) -> ((v6 v8) ((v1 v8) v9))))) => (((v7 v2) v3) (fun v11 : set => (fun v12 : ((In v11) v2) => ((((v4 v11) v12) v6) (fun v13 : set => (fun v14 : (set -> set) => (fun v15 : (forall v16 : set, (((In v16) v13) -> ((v6 v16) (v14 v16)))) => (((v7 v13) v14) (fun v17 : set => (fun v18 : ((In v17) v13) => ((v15 v17) v18)))))))))))))))))
```

## In_rec_G_ii_c (#283)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3665 : (set -> ((set -> (set -> set)) -> (set -> set))), (forall x3666 : set, (forall x3667 : (set -> (set -> set)), ((forall x3668 : set, (((In x3668) x3666) -> (((In_rec_G_ii x3665) x3668) (x3667 x3668)))) -> (((In_rec_G_ii x3665) x3666) ((x3665 x3666) x3667))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set (-> (-> set (-> set set)) (-> set set)))) (λ (: _b1 set) (λ (: _b2 (-> set (-> set set))) (λ (: _b3 (∀ (: _b3 set) (-> (In _b3 _b1) (In_rec_G_ii _b0 _b3 (_b2 _b3))))) (λ (: _b4 (-> set (-> (-> set set) Prop))) (λ (: _b5 (∀ (: _b5 set) (∀ (: _b6 (-> set (-> set set))) (-> (∀ (: _b7 set) (-> (In _b7 _b5) (_b4 _b7 (_b6 _b7)))) (_b4 _b5 (_b0 _b5 _b6)))))) (_b5 _b1 _b2 (λ (: _b6 set) (λ (: _b7 (In _b6 _b1)) (_b3 _b6 _b7 _b4 (λ (: _b8 set) (λ (: _b9 (-> set (-> set set))) (λ (: _b10 (∀ (: _b10 set) (-> (In _b10 _b8) (_b4 _b10 (_b9 _b10))))) (_b5 _b8 _b9 (λ (: _b11 set) (λ (: _b12 (In _b11 _b8)) (_b10 _b11 _b12)))))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> ((set -> (set -> set)) -> (set -> set))) => (fun v2 : set => (fun v3 : (set -> (set -> set)) => (fun v4 : (forall v5 : set, (((In v5) v2) -> (((In_rec_G_ii v1) v5) (v3 v5)))) => (fun v6 : (set -> ((set -> set) -> Prop)) => (fun v7 : (forall v8 : set, (forall v9 : (set -> (set -> set)), ((forall v10 : set, (((In v10) v8) -> ((v6 v10) (v9 v10)))) -> ((v6 v8) ((v1 v8) v9))))) => (((v7 v2) v3) (fun v11 : set => (fun v12 : ((In v11) v2) => ((((v4 v11) v12) v6) (fun v13 : set => (fun v14 : (set -> (set -> set)) => (fun v15 : (forall v16 : set, (((In v16) v13) -> ((v6 v16) (v14 v16)))) => (((v7 v13) v14) (fun v17 : set => (fun v18 : ((In v17) v13) => ((v15 v17) v18)))))))))))))))))
```

## In_rec_ii_eq (#288)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3809 : (set -> ((set -> (set -> set)) -> (set -> set))), ((forall x3810 : set, (forall x3811 : (set -> (set -> set)), (forall x3812 : (set -> (set -> set)), ((forall x3813 : set, (((In x3813) x3810) -> (((eq (set -> set)) (x3811 x3813)) (x3812 x3813)))) -> (((eq (set -> set)) ((x3809 x3810) x3811)) ((x3809 x3810) x3812)))))) -> (forall x3814 : set, (((eq (set -> set)) ((In_rec_ii x3809) x3814)) ((x3809 x3814) (In_rec_ii x3809))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set (-> (-> set (-> set set)) (-> set set)))) (λ (: _b1 (∀ (: _b1 set) (∀ (: _b2 (-> set (-> set set))) (∀ (: _b3 (-> set (-> set set))) (-> (∀ (: _b4 set) (-> (In _b4 _b1) (eq (-> set set) (_b2 _b4) (_b3 _b4)))) (eq (-> set set) (_b0 _b1 _b2) (_b0 _b1 _b3))))))) (λ (: _b2 set) (In_rec_G_ii_f _b0 (λ (: _b3 set) (λ (: _b4 (-> set (-> set set))) (λ (: _b5 (-> set (-> set set))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b3) (eq (-> set set) (_b4 _b6) (_b5 _b6))))) (_b1 _b3 _b4 _b5 (λ (: _b7 set) (λ (: _b8 (In _b7 _b3)) (_b6 _b7 _b8)))))))) _b2 (In_rec_ii _b0 _b2) (_b0 _b2 (In_rec_ii _b0)) (In_rec_G_ii_In_rec_ii _b0 (λ (: _b3 set) (λ (: _b4 (-> set (-> set set))) (λ (: _b5 (-> set (-> set set))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b3) (eq (-> set set) (_b4 _b6) (_b5 _b6))))) (_b1 _b3 _b4 _b5 (λ (: _b7 set) (λ (: _b8 (In _b7 _b3)) (_b6 _b7 _b8)))))))) _b2) (In_rec_G_ii_In_rec_ii_d _b0 (λ (: _b3 set) (λ (: _b4 (-> set (-> set set))) (λ (: _b5 (-> set (-> set set))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b3) (eq (-> set set) (_b4 _b6) (_b5 _b6))))) (_b1 _b3 _b4 _b5 (λ (: _b7 set) (λ (: _b8 (In _b7 _b3)) (_b6 _b7 _b8)))))))) _b2)))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> ((set -> (set -> set)) -> (set -> set))) => (fun v2 : (forall v3 : set, (forall v4 : (set -> (set -> set)), (forall v5 : (set -> (set -> set)), ((forall v6 : set, (((In v6) v3) -> (((eq (set -> set)) (v4 v6)) (v5 v6)))) -> (((eq (set -> set)) ((v1 v3) v4)) ((v1 v3) v5)))))) => (fun v7 : set => (((((((In_rec_G_ii_f v1) (fun v8 : set => (fun v9 : (set -> (set -> set)) => (fun v10 : (set -> (set -> set)) => (fun v11 : (forall v12 : set, (((In v12) v8) -> (((eq (set -> set)) (v9 v12)) (v10 v12)))) => ((((v2 v8) v9) v10) (fun v13 : set => (fun v14 : ((In v13) v8) => ((v11 v13) v14))))))))) v7) ((In_rec_ii v1) v7)) ((v1 v7) (In_rec_ii v1))) (((In_rec_G_ii_In_rec_ii v1) (fun v15 : set => (fun v16 : (set -> (set -> set)) => (fun v17 : (set -> (set -> set)) => (fun v18 : (forall v19 : set, (((In v19) v15) -> (((eq (set -> set)) (v16 v19)) (v17 v19)))) => ((((v2 v15) v16) v17) (fun v20 : set => (fun v21 : ((In v20) v15) => ((v18 v20) v21))))))))) v7)) (((In_rec_G_ii_In_rec_ii_d v1) (fun v22 : set => (fun v23 : (set -> (set -> set)) => (fun v24 : (set -> (set -> set)) => (fun v25 : (forall v26 : set, (((In v26) v22) -> (((eq (set -> set)) (v23 v26)) (v24 v26)))) => ((((v2 v22) v23) v24) (fun v27 : set => (fun v28 : ((In v27) v22) => ((v25 v27) v28))))))))) v7)))))
```

## In_rec_G_iii_c (#291)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3831 : (set -> ((set -> (set -> (set -> set))) -> (set -> (set -> set)))), (forall x3832 : set, (forall x3833 : (set -> (set -> (set -> set))), ((forall x3834 : set, (((In x3834) x3832) -> (((In_rec_G_iii x3831) x3834) (x3833 x3834)))) -> (((In_rec_G_iii x3831) x3832) ((x3831 x3832) x3833))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set (-> (-> set (-> set (-> set set))) (-> set (-> set set))))) (λ (: _b1 set) (λ (: _b2 (-> set (-> set (-> set set)))) (λ (: _b3 (∀ (: _b3 set) (-> (In _b3 _b1) (In_rec_G_iii _b0 _b3 (_b2 _b3))))) (λ (: _b4 (-> set (-> (-> set (-> set set)) Prop))) (λ (: _b5 (∀ (: _b5 set) (∀ (: _b6 (-> set (-> set (-> set set)))) (-> (∀ (: _b7 set) (-> (In _b7 _b5) (_b4 _b7 (_b6 _b7)))) (_b4 _b5 (_b0 _b5 _b6)))))) (_b5 _b1 _b2 (λ (: _b6 set) (λ (: _b7 (In _b6 _b1)) (_b3 _b6 _b7 _b4 (λ (: _b8 set) (λ (: _b9 (-> set (-> set (-> set set)))) (λ (: _b10 (∀ (: _b10 set) (-> (In _b10 _b8) (_b4 _b10 (_b9 _b10))))) (_b5 _b8 _b9 (λ (: _b11 set) (λ (: _b12 (In _b11 _b8)) (_b10 _b11 _b12)))))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> ((set -> (set -> (set -> set))) -> (set -> (set -> set)))) => (fun v2 : set => (fun v3 : (set -> (set -> (set -> set))) => (fun v4 : (forall v5 : set, (((In v5) v2) -> (((In_rec_G_iii v1) v5) (v3 v5)))) => (fun v6 : (set -> ((set -> (set -> set)) -> Prop)) => (fun v7 : (forall v8 : set, (forall v9 : (set -> (set -> (set -> set))), ((forall v10 : set, (((In v10) v8) -> ((v6 v10) (v9 v10)))) -> ((v6 v8) ((v1 v8) v9))))) => (((v7 v2) v3) (fun v11 : set => (fun v12 : ((In v11) v2) => ((((v4 v11) v12) v6) (fun v13 : set => (fun v14 : (set -> (set -> (set -> set))) => (fun v15 : (forall v16 : set, (((In v16) v13) -> ((v6 v16) (v14 v16)))) => (((v7 v13) v14) (fun v17 : set => (fun v18 : ((In v17) v13) => ((v15 v17) v18)))))))))))))))))
```

## In_rec_iii_eq (#296)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3975 : (set -> ((set -> (set -> (set -> set))) -> (set -> (set -> set)))), ((forall x3976 : set, (forall x3977 : (set -> (set -> (set -> set))), (forall x3978 : (set -> (set -> (set -> set))), ((forall x3979 : set, (((In x3979) x3976) -> (((eq (set -> (set -> set))) (x3977 x3979)) (x3978 x3979)))) -> (((eq (set -> (set -> set))) ((x3975 x3976) x3977)) ((x3975 x3976) x3978)))))) -> (forall x3980 : set, (((eq (set -> (set -> set))) ((In_rec_iii x3975) x3980)) ((x3975 x3980) (In_rec_iii x3975))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set (-> (-> set (-> set (-> set set))) (-> set (-> set set))))) (λ (: _b1 (∀ (: _b1 set) (∀ (: _b2 (-> set (-> set (-> set set)))) (∀ (: _b3 (-> set (-> set (-> set set)))) (-> (∀ (: _b4 set) (-> (In _b4 _b1) (eq (-> set (-> set set)) (_b2 _b4) (_b3 _b4)))) (eq (-> set (-> set set)) (_b0 _b1 _b2) (_b0 _b1 _b3))))))) (λ (: _b2 set) (In_rec_G_iii_f _b0 (λ (: _b3 set) (λ (: _b4 (-> set (-> set (-> set set)))) (λ (: _b5 (-> set (-> set (-> set set)))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b3) (eq (-> set (-> set set)) (_b4 _b6) (_b5 _b6))))) (_b1 _b3 _b4 _b5 (λ (: _b7 set) (λ (: _b8 (In _b7 _b3)) (_b6 _b7 _b8)))))))) _b2 (In_rec_iii _b0 _b2) (_b0 _b2 (In_rec_iii _b0)) (In_rec_G_iii_In_rec_iii _b0 (λ (: _b3 set) (λ (: _b4 (-> set (-> set (-> set set)))) (λ (: _b5 (-> set (-> set (-> set set)))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b3) (eq (-> set (-> set set)) (_b4 _b6) (_b5 _b6))))) (_b1 _b3 _b4 _b5 (λ (: _b7 set) (λ (: _b8 (In _b7 _b3)) (_b6 _b7 _b8)))))))) _b2) (In_rec_G_iii_In_rec_iii_d _b0 (λ (: _b3 set) (λ (: _b4 (-> set (-> set (-> set set)))) (λ (: _b5 (-> set (-> set (-> set set)))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b3) (eq (-> set (-> set set)) (_b4 _b6) (_b5 _b6))))) (_b1 _b3 _b4 _b5 (λ (: _b7 set) (λ (: _b8 (In _b7 _b3)) (_b6 _b7 _b8)))))))) _b2)))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> ((set -> (set -> (set -> set))) -> (set -> (set -> set)))) => (fun v2 : (forall v3 : set, (forall v4 : (set -> (set -> (set -> set))), (forall v5 : (set -> (set -> (set -> set))), ((forall v6 : set, (((In v6) v3) -> (((eq (set -> (set -> set))) (v4 v6)) (v5 v6)))) -> (((eq (set -> (set -> set))) ((v1 v3) v4)) ((v1 v3) v5)))))) => (fun v7 : set => (((((((In_rec_G_iii_f v1) (fun v8 : set => (fun v9 : (set -> (set -> (set -> set))) => (fun v10 : (set -> (set -> (set -> set))) => (fun v11 : (forall v12 : set, (((In v12) v8) -> (((eq (set -> (set -> set))) (v9 v12)) (v10 v12)))) => ((((v2 v8) v9) v10) (fun v13 : set => (fun v14 : ((In v13) v8) => ((v11 v13) v14))))))))) v7) ((In_rec_iii v1) v7)) ((v1 v7) (In_rec_iii v1))) (((In_rec_G_iii_In_rec_iii v1) (fun v15 : set => (fun v16 : (set -> (set -> (set -> set))) => (fun v17 : (set -> (set -> (set -> set))) => (fun v18 : (forall v19 : set, (((In v19) v15) -> (((eq (set -> (set -> set))) (v16 v19)) (v17 v19)))) => ((((v2 v15) v16) v17) (fun v20 : set => (fun v21 : ((In v20) v15) => ((v18 v20) v21))))))))) v7)) (((In_rec_G_iii_In_rec_iii_d v1) (fun v22 : set => (fun v23 : (set -> (set -> (set -> set))) => (fun v24 : (set -> (set -> (set -> set))) => (fun v25 : (forall v26 : set, (((In v26) v22) -> (((eq (set -> (set -> set))) (v23 v26)) (v24 v26)))) => ((((v2 v22) v23) v24) (fun v27 : set => (fun v28 : ((In v27) v22) => ((v25 v27) v28))))))))) v7)))))
```

## Subq_Sing0_1 (#343)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((Subq (Sing Empty)) (ordsucc Empty))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 (Sing meg_Empty))) (binunion_Subq_2 meg_Empty (Sing meg_Empty) _b0 _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) (Sing Empty)) => ((((binunion_Subq_2 Empty) (Sing Empty)) v1) v2)))
```

## eq_1_Sing0 (#345)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((eq set) (ordsucc Empty)) (Sing Empty))
```
Proof (MeTTa):
```
(set_ext (ordsucc meg_Empty) (Sing meg_Empty) Subq_1_Sing0 Subq_Sing0_1)
```
Proof (Lean):
```lean
exact ((((set_ext (ordsucc Empty)) (Sing Empty)) Subq_1_Sing0) Subq_Sing0_1)
```

## ZF_closed_E (#348)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4990 : set, ((ZF_closed x4990) -> (forall x4991 : Prop, (((Union_closed x4990) -> ((Power_closed x4990) -> ((Repl_closed x4990) -> x4991))) -> x4991))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ZF_closed _b0)) (λ (: _b2 Prop) (λ (: _b3 (-> (Union_closed _b0) (-> (Power_closed _b0) (-> (Repl_closed _b0) _b2)))) (_b3 (andEL (Union_closed _b0) (Power_closed _b0) (andEL (meg_and (Union_closed _b0) (Power_closed _b0)) (Repl_closed _b0) _b1)) (andER (Union_closed _b0) (Power_closed _b0) (andEL (meg_and (Union_closed _b0) (Power_closed _b0)) (Repl_closed _b0) _b1)) (andER (meg_and (Union_closed _b0) (Power_closed _b0)) (Repl_closed _b0) _b1))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ZF_closed v1) => (fun v3 : Prop => (fun v4 : ((Union_closed v1) -> ((Power_closed v1) -> ((Repl_closed v1) -> v3))) => (((v4 (((andEL (Union_closed v1)) (Power_closed v1)) (((andEL ((and (Union_closed v1)) (Power_closed v1))) (Repl_closed v1)) v2))) (((andER (Union_closed v1)) (Power_closed v1)) (((andEL ((and (Union_closed v1)) (Power_closed v1))) (Repl_closed v1)) v2))) (((andER ((and (Union_closed v1)) (Power_closed v1))) (Repl_closed v1)) v2))))))
```

## ZF_Union_closed (#349)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5000 : set, ((ZF_closed x5000) -> (forall x5001 : set, (((In x5001) x5000) -> ((In (Union x5001)) x5000)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ZF_closed _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (andEL (Union_closed _b0) (Power_closed _b0) (andEL (meg_and (Union_closed _b0) (Power_closed _b0)) (Repl_closed _b0) _b1) _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ZF_closed v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => (((((andEL (Union_closed v1)) (Power_closed v1)) (((andEL ((and (Union_closed v1)) (Power_closed v1))) (Repl_closed v1)) v2)) v3) v4)))))
```

## ZF_Power_closed (#350)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5008 : set, ((ZF_closed x5008) -> (forall x5009 : set, (((In x5009) x5008) -> ((In (Power x5009)) x5008)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ZF_closed _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (andER (Union_closed _b0) (Power_closed _b0) (andEL (meg_and (Union_closed _b0) (Power_closed _b0)) (Repl_closed _b0) _b1) _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ZF_closed v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => (((((andER (Union_closed v1)) (Power_closed v1)) (((andEL ((and (Union_closed v1)) (Power_closed v1))) (Repl_closed v1)) v2)) v3) v4)))))
```

## ZF_Repl_closed (#351)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5016 : set, ((ZF_closed x5016) -> (forall x5017 : set, (((In x5017) x5016) -> (forall x5018 : (set -> set), ((forall x5019 : set, (((In x5019) x5017) -> ((In (x5018 x5019)) x5016))) -> ((In ((Repl x5017) (fun x5020 : set => (x5018 x5020)))) x5016)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ZF_closed _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 (-> set set)) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 _b2) (In (_b4 _b5) _b0)))) (andER (meg_and (Union_closed _b0) (Power_closed _b0)) (Repl_closed _b0) _b1 _b2 _b3 _b4 (λ (: _b6 set) (λ (: _b7 (In _b6 _b2)) (_b5 _b6 _b7))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ZF_closed v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => (fun v5 : (set -> set) => (fun v6 : (forall v7 : set, (((In v7) v3) -> ((In (v5 v7)) v1))) => (((((((andER ((and (Union_closed v1)) (Power_closed v1))) (Repl_closed v1)) v2) v3) v4) v5) (fun v8 : set => (fun v9 : ((In v8) v3) => ((v6 v8) v9))))))))))
```

## ZF_Sing_closed (#353)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5097 : set, ((ZF_closed x5097) -> (forall x5098 : set, (((In x5098) x5097) -> ((In (Sing x5098)) x5097)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ZF_closed _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (ZF_UPair_closed _b0 _b1 _b2 _b3 _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ZF_closed v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => ((((((ZF_UPair_closed v1) v2) v3) v4) v3) v4)))))
```

## ZF_binunion_closed (#354)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5103 : set, ((ZF_closed x5103) -> (forall x5104 : set, (((In x5104) x5103) -> (forall x5105 : set, (((In x5105) x5103) -> ((In ((binunion x5104) x5105)) x5103)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ZF_closed _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 set) (λ (: _b5 (In _b4 _b0)) (andEL (Union_closed _b0) (Power_closed _b0) (andEL (meg_and (Union_closed _b0) (Power_closed _b0)) (Repl_closed _b0) _b1) (UPair _b2 _b4) (ZF_UPair_closed _b0 _b1 _b2 _b3 _b4 _b5))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ZF_closed v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => (fun v5 : set => (fun v6 : ((In v5) v1) => (((((andEL (Union_closed v1)) (Power_closed v1)) (((andEL ((and (Union_closed v1)) (Power_closed v1))) (Repl_closed v1)) v2)) ((UPair v3) v5)) ((((((ZF_UPair_closed v1) v2) v3) v4) v5) v6))))))))
```

## ZF_ordsucc_closed (#355)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5112 : set, ((ZF_closed x5112) -> (forall x5113 : set, (((In x5113) x5112) -> ((In (ordsucc x5113)) x5112)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ZF_closed _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (ZF_binunion_closed _b0 _b1 _b2 _b3 (Sing _b2) (ZF_Sing_closed _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ZF_closed v1) => (fun v3 : set => (fun v4 : ((In v3) v1) => ((((((ZF_binunion_closed v1) v2) v3) v4) (Sing v3)) ((((ZF_Sing_closed v1) v2) v3) v4))))))
```

## nat_p_UnivOf_Empty (#356)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5118 : set, ((nat_p x5118) -> ((In x5118) (UnivOf Empty))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (nat_p _b0)) (_b1 (λ (: _b2 set) (In _b2 (UnivOf meg_Empty))) (UnivOf_In meg_Empty) (λ (: _b2 set) (λ (: _b3 ((λ (: _b3 set) (In _b3 (UnivOf meg_Empty))) _b2)) (ZF_ordsucc_closed (UnivOf meg_Empty) (UnivOf_ZF_closed meg_Empty) _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (nat_p v1) => (((v2 (fun v3 : set => ((In v3) (UnivOf Empty)))) (UnivOf_In Empty)) (fun v4 : set => (fun v5 : ((fun v6 : set => ((In v6) (UnivOf Empty))) v4) => ((((ZF_ordsucc_closed (UnivOf Empty)) (UnivOf_ZF_closed Empty)) v4) v5))))))
```

## form100_22_v2 (#361)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5134 : (set -> set), (not (((inj (Power omega)) omega) x5134)))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set set)) (form100_63_injCantor omega _b0))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> set) => ((form100_63_injCantor omega) v1))
```

## form100_22_v3 (#362)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5135 : (set -> set), (not (((surj omega) (Power omega)) x5135)))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set set)) (form100_63_surjCantor omega _b0))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> set) => ((form100_63_surjCantor omega) v1))
```

## form100_22_v1 (#363)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (not ((equip omega) (Power omega)))
```
Proof (MeTTa):
```
(λ (: _b0 (equip omega (Power omega))) (equip_sym omega (Power omega) _b0 meg_False (λ (: _b1 (-> set set)) (λ (: _b2 ((λ (: _b2 (-> set set)) (bij (Power omega) omega _b2)) _b1)) (form100_63_injCantor omega _b1 (andEL (meg_and (∀ (: _b3 set) (-> (In _b3 (Power omega)) (In (_b1 _b3) omega))) (∀ (: _b3 set) (-> (In _b3 (Power omega)) (∀ (: _b5 set) (-> (In _b5 (Power omega)) (-> (eq set (_b1 _b3) (_b1 _b5)) (eq set _b3 _b5))))))) (∀ (: _b3 set) (-> (In _b3 omega) (ex set (λ (: _b5 set) (meg_and (In _b5 (Power omega)) (eq set (_b1 _b5) _b3)))))) _b2))))))
```
Proof (Lean):
```lean
exact (fun v1 : ((equip omega) (Power omega)) => (((((equip_sym omega) (Power omega)) v1) False) (fun v2 : (set -> set) => (fun v3 : ((fun v4 : (set -> set) => (((bij (Power omega)) omega) v4)) v2) => (((form100_63_injCantor omega) v2) (((andEL ((and (forall v5 : set, (((In v5) (Power omega)) -> ((In (v2 v5)) omega)))) (forall v6 : set, (((In v6) (Power omega)) -> (forall v7 : set, (((In v7) (Power omega)) -> ((((eq set) (v2 v6)) (v2 v7)) -> (((eq set) v6) v7)))))))) (forall v8 : set, (((In v8) omega) -> ((ex set) (fun v9 : set => ((and ((In v9) (Power omega))) (((eq set) (v2 v9)) v8))))))) v3))))))
```

## ordsucc_omega_ordinal (#366)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (ordinal (ordsucc omega))
```
Proof (MeTTa):
```
(ordinal_ordsucc omega omega_ordinal)
```
Proof (Lean):
```lean
exact ((ordinal_ordsucc omega) omega_ordinal)
```

## nat_finite (#368)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5180 : set, ((nat_p x5180) -> (finite x5180)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (nat_p _b0)) (λ (: _b2 Prop) (λ (: _b3 (∀ (: _b3 set) (-> ((λ (: _b4 set) (meg_and (In _b4 omega) (equip _b0 _b4))) _b3) _b2))) (_b3 _b0 (andI (In _b0 omega) (equip _b0 _b0) (nat_p_omega _b0 _b1) (_b1 (λ (: _b4 set) (equip _b4 _b4)) (equip_ref meg_Empty) (λ (: _b4 set) (λ (: _b5 ((λ (: _b5 set) (equip _b5 _b5)) _b4)) (equip_ref (ordsucc _b4)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (nat_p v1) => (fun v3 : Prop => (fun v4 : (forall v5 : set, (((fun v6 : set => ((and ((In v6) omega)) ((equip v1) v6))) v5) -> v3)) => ((v4 v1) ((((andI ((In v1) omega)) ((equip v1) v1)) ((nat_p_omega v1) v2)) (((v2 (fun v7 : set => ((equip v7) v7))) (equip_ref Empty)) (fun v8 : set => (fun v9 : ((fun v10 : set => ((equip v10) v10)) v8) => (equip_ref (ordsucc v8)))))))))))
```

## finite_Empty (#370)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (finite Empty)
```
Proof (MeTTa):
```
(nat_finite meg_Empty nat_0)
```
Proof (Lean):
```lean
exact ((nat_finite Empty) nat_0)
```

## Inj1NE1 (#400)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x10932 : set, (((neq set) (Inj1 x10932)) Empty))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (eq set (Inj1 _b0) meg_Empty)) (EmptyE meg_Empty (_b1 (λ (: _b2 set) (λ (: _b3 set) (In meg_Empty _b2))) (Inj1I1 _b0)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (((eq set) (Inj1 v1)) Empty) => ((EmptyE Empty) ((v2 (fun v3 : set => (fun v4 : set => ((In Empty) v3)))) (Inj1I1 v1)))))
```

## Inj0I (#403)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x10942 : set, (forall x10943 : set, (((In x10943) x10942) -> ((In (Inj1 x10943)) (Inj0 x10942)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 _b0)) (ReplI _b0 Inj1 _b1 _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) v1) => ((((ReplI v1) Inj1) v2) v3))))
```

## Inj1_setsum (#415)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11094 : set, (forall x11095 : set, (forall x11096 : set, (((In x11096) x11095) -> ((In (Inj1 x11096)) ((setsum x11094) x11095))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 _b1)) (binunionI2 (Repl _b0 (λ (: _b4 set) (Inj0 _b4))) (Repl _b1 (λ (: _b4 set) (Inj1 _b4))) (Inj1 _b2) (ReplI _b1 Inj1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) v2) => ((((binunionI2 ((Repl v1) (fun v5 : set => (Inj0 v5)))) ((Repl v2) (fun v6 : set => (Inj1 v6)))) (Inj1 v3)) ((((ReplI v2) Inj1) v3) v4))))))
```

## proj0_Sigma (#436)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11463 : set, (forall x11464 : (set -> set), (forall x11465 : set, (((In x11465) ((Sigma x11463) (fun x11466 : set => (x11464 x11466)))) -> ((In (proj0 x11465)) x11463)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Sigma _b0 (λ (: _b3 set) (_b1 _b3))))) (andER (eq set (setsum (proj0 _b2) (proj1 _b2)) _b2) (In (proj0 _b2) _b0) (andEL (meg_and (eq set (setsum (proj0 _b2) (proj1 _b2)) _b2) (In (proj0 _b2) _b0)) (In (proj1 _b2) (_b1 (proj0 _b2))) (Sigma_eta_proj0_proj1 _b0 _b1 _b2 _b3)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) ((Sigma v1) (fun v5 : set => (v2 v5)))) => (((andER (((eq set) ((setsum (proj0 v3)) (proj1 v3))) v3)) ((In (proj0 v3)) v1)) (((andEL ((and (((eq set) ((setsum (proj0 v3)) (proj1 v3))) v3)) ((In (proj0 v3)) v1))) ((In (proj1 v3)) (v2 (proj0 v3)))) ((((Sigma_eta_proj0_proj1 v1) v2) v3) v4)))))))
```

## proj1_Sigma (#437)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11475 : set, (forall x11476 : (set -> set), (forall x11477 : set, (((In x11477) ((Sigma x11475) (fun x11478 : set => (x11476 x11478)))) -> ((In (proj1 x11477)) (x11476 (proj0 x11477)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Sigma _b0 (λ (: _b3 set) (_b1 _b3))))) (andER (meg_and (eq set (setsum (proj0 _b2) (proj1 _b2)) _b2) (In (proj0 _b2) _b0)) (In (proj1 _b2) (_b1 (proj0 _b2))) (Sigma_eta_proj0_proj1 _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) ((Sigma v1) (fun v5 : set => (v2 v5)))) => (((andER ((and (((eq set) ((setsum (proj0 v3)) (proj1 v3))) v3)) ((In (proj0 v3)) v1))) ((In (proj1 v3)) (v2 (proj0 v3)))) ((((Sigma_eta_proj0_proj1 v1) v2) v3) v4))))))
```

## lamI (#443)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11550 : set, (forall x11551 : (set -> set), (forall x11552 : set, (((In x11552) x11550) -> (forall x11553 : set, (((In x11553) (x11551 x11552)) -> ((In ((setsum x11552) x11553)) ((Sigma x11550) (fun x11554 : set => (x11551 x11554))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 set) (λ (: _b5 (In _b4 (_b1 _b2))) (pair_Sigma _b0 _b1 _b2 _b3 _b4 _b5)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) v1) => (fun v5 : set => (fun v6 : ((In v5) (v2 v3)) => ((((((pair_Sigma v1) v2) v3) v4) v5) v6)))))))
```

## lamE (#444)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11555 : set, (forall x11556 : (set -> set), (forall x11557 : set, (((In x11557) ((Sigma x11555) (fun x11558 : set => (x11556 x11558)))) -> ((ex set) (fun x11559 : set => ((and ((In x11559) x11555)) ((ex set) (fun x11560 : set => ((and ((In x11560) (x11556 x11559))) (((eq set) x11557) ((setsum x11559) x11560))))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Sigma _b0 (λ (: _b3 set) (_b1 _b3))))) (Sigma_E _b0 _b1 _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) ((Sigma v1) (fun v5 : set => (v2 v5)))) => ((((Sigma_E v1) v2) v3) v4)))))
```

## proj0_ap_0 (#448)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11628 : set, (((eq set) (proj0 x11628)) ((ap x11628) Empty)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (set_ext (proj0 _b0) (ap _b0 meg_Empty) (λ (: _b1 set) (λ (: _b2 (In _b1 (proj0 _b0))) (apI _b0 meg_Empty _b1 (proj0E _b0 _b1 _b2)))) (λ (: _b1 set) (λ (: _b2 (In _b1 (ap _b0 meg_Empty))) (proj0I _b0 _b1 (apE _b0 meg_Empty _b1 _b2))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => ((((set_ext (proj0 v1)) ((ap v1) Empty)) (fun v2 : set => (fun v3 : ((In v2) (proj0 v1)) => ((((apI v1) Empty) v2) (((proj0E v1) v2) v3))))) (fun v4 : set => (fun v5 : ((In v4) ((ap v1) Empty)) => (((proj0I v1) v4) ((((apE v1) Empty) v4) v5))))))
```

## proj1_ap_1 (#449)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11634 : set, (((eq set) (proj1 x11634)) ((ap x11634) (ordsucc Empty))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (set_ext (proj1 _b0) (ap _b0 (ordsucc meg_Empty)) (λ (: _b1 set) (λ (: _b2 (In _b1 (proj1 _b0))) (apI _b0 (ordsucc meg_Empty) _b1 (proj1E _b0 _b1 _b2)))) (λ (: _b1 set) (λ (: _b2 (In _b1 (ap _b0 (ordsucc meg_Empty)))) (proj1I _b0 _b1 (apE _b0 (ordsucc meg_Empty) _b1 _b2))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => ((((set_ext (proj1 v1)) ((ap v1) (ordsucc Empty))) (fun v2 : set => (fun v3 : ((In v2) (proj1 v1)) => ((((apI v1) (ordsucc Empty)) v2) (((proj1E v1) v2) v3))))) (fun v4 : set => (fun v5 : ((In v4) ((ap v1) (ordsucc Empty))) => (((proj1I v1) v4) ((((apE v1) (ordsucc Empty)) v4) v5))))))
```

## tuple_2_Sigma (#468)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11926 : set, (forall x11927 : (set -> set), (forall x11928 : set, (((In x11928) x11926) -> (forall x11929 : set, (((In x11929) (x11927 x11928)) -> ((In ((Sigma (ordsucc (ordsucc Empty))) (fun x11930 : set => (((If_i (((eq set) x11930) Empty)) x11928) x11929)))) ((Sigma x11926) (fun x11931 : set => (x11927 x11931))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 set) (λ (: _b5 (In _b4 (_b1 _b2))) (lamI2 _b0 _b1 _b2 _b3 _b4 _b5)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) v1) => (fun v5 : set => (fun v6 : ((In v5) (v2 v3)) => ((((((lamI2 v1) v2) v3) v4) v5) v6)))))))
```

## PNoEq_ref_ (#474)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11980 : set, (forall x11981 : (set -> Prop), (((PNoEq_ x11980) x11981) x11981)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (andI (-> (_b1 _b2) (_b1 _b2)) (-> (_b1 _b2) (_b1 _b2)) (λ (: _b4 (_b1 _b2)) _b4) (λ (: _b4 (_b1 _b2)) _b4))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : set => (fun v4 : ((In v3) v1) => ((((andI ((v2 v3) -> (v2 v3))) ((v2 v3) -> (v2 v3))) (fun v5 : (v2 v3) => v5)) (fun v6 : (v2 v3) => v6))))))
```

## PNoEq_sym_ (#475)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11986 : set, (forall x11987 : (set -> Prop), (forall x11988 : (set -> Prop), ((((PNoEq_ x11986) x11987) x11988) -> (((PNoEq_ x11986) x11988) x11987)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 (-> set Prop)) (λ (: _b3 (PNoEq_ _b0 _b1 _b2)) (λ (: _b4 set) (λ (: _b5 (In _b4 _b0)) (andI (-> (_b2 _b4) (_b1 _b4)) (-> (_b1 _b4) (_b2 _b4)) (λ (: _b6 (_b2 _b4)) (iffER (_b1 _b4) (_b2 _b4) (_b3 _b4 _b5) _b6)) (λ (: _b6 (_b1 _b4)) (iffEL (_b1 _b4) (_b2 _b4) (_b3 _b4 _b5) _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : (set -> Prop) => (fun v4 : (((PNoEq_ v1) v2) v3) => (fun v5 : set => (fun v6 : ((In v5) v1) => ((((andI ((v3 v5) -> (v2 v5))) ((v2 v5) -> (v3 v5))) (fun v7 : (v3 v5) => ((((iffER (v2 v5)) (v3 v5)) ((v4 v5) v6)) v7))) (fun v8 : (v2 v5) => ((((iffEL (v2 v5)) (v3 v5)) ((v4 v5) v6)) v8)))))))))
```

## PNoEq_tra_ (#476)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11995 : set, (forall x11996 : (set -> Prop), (forall x11997 : (set -> Prop), (forall x11998 : (set -> Prop), ((((PNoEq_ x11995) x11996) x11997) -> ((((PNoEq_ x11995) x11997) x11998) -> (((PNoEq_ x11995) x11996) x11998)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 (-> set Prop)) (λ (: _b3 (-> set Prop)) (λ (: _b4 (PNoEq_ _b0 _b1 _b2)) (λ (: _b5 (PNoEq_ _b0 _b2 _b3)) (λ (: _b6 set) (λ (: _b7 (In _b6 _b0)) (andI (-> (_b1 _b6) (_b3 _b6)) (-> (_b3 _b6) (_b1 _b6)) (λ (: _b8 (_b1 _b6)) (iffEL (_b2 _b6) (_b3 _b6) (_b5 _b6 _b7) (iffEL (_b1 _b6) (_b2 _b6) (_b4 _b6 _b7) _b8))) (λ (: _b8 (_b3 _b6)) (iffER (_b1 _b6) (_b2 _b6) (_b4 _b6 _b7) (iffER (_b2 _b6) (_b3 _b6) (_b5 _b6 _b7) _b8))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : (set -> Prop) => (fun v4 : (set -> Prop) => (fun v5 : (((PNoEq_ v1) v2) v3) => (fun v6 : (((PNoEq_ v1) v3) v4) => (fun v7 : set => (fun v8 : ((In v7) v1) => ((((andI ((v2 v7) -> (v4 v7))) ((v4 v7) -> (v2 v7))) (fun v9 : (v2 v7) => ((((iffEL (v3 v7)) (v4 v7)) ((v6 v7) v8)) ((((iffEL (v2 v7)) (v3 v7)) ((v5 v7) v8)) v9)))) (fun v10 : (v4 v7) => ((((iffER (v2 v7)) (v3 v7)) ((v5 v7) v8)) ((((iffER (v3 v7)) (v4 v7)) ((v6 v7) v8)) v10))))))))))))
```

## PNoLt_E_ (#479)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12027 : set, (forall x12028 : (set -> Prop), (forall x12029 : (set -> Prop), ((((PNoLt_ x12027) x12028) x12029) -> (forall x12030 : Prop, ((forall x12031 : set, (((In x12031) x12027) -> ((((PNoEq_ x12031) x12028) x12029) -> ((not (x12028 x12031)) -> ((x12029 x12031) -> x12030))))) -> x12030))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 (-> set Prop)) (λ (: _b3 (PNoLt_ _b0 _b1 _b2)) (λ (: _b4 Prop) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 _b0) (-> (PNoEq_ _b5 _b1 _b2) (-> (meg_not (_b1 _b5)) (-> (_b2 _b5) _b4)))))) (_b3 _b4 (λ (: _b6 set) (λ (: _b7 ((λ (: _b7 set) (meg_and (In _b7 _b0) (meg_and (meg_and (PNoEq_ _b7 _b1 _b2) (meg_not (_b1 _b7))) (_b2 _b7)))) _b6)) (_b5 _b6 (andEL (In _b6 _b0) (meg_and (meg_and (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6))) (_b2 _b6)) _b7) (andEL (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6)) (andEL (meg_and (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6))) (_b2 _b6) (andER (In _b6 _b0) (meg_and (meg_and (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6))) (_b2 _b6)) _b7))) (andER (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6)) (andEL (meg_and (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6))) (_b2 _b6) (andER (In _b6 _b0) (meg_and (meg_and (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6))) (_b2 _b6)) _b7))) (andER (meg_and (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6))) (_b2 _b6) (andER (In _b6 _b0) (meg_and (meg_and (PNoEq_ _b6 _b1 _b2) (meg_not (_b1 _b6))) (_b2 _b6)) _b7))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : (set -> Prop) => (fun v4 : (((PNoLt_ v1) v2) v3) => (fun v5 : Prop => (fun v6 : (forall v7 : set, (((In v7) v1) -> ((((PNoEq_ v7) v2) v3) -> ((not (v2 v7)) -> ((v3 v7) -> v5))))) => ((v4 v5) (fun v8 : set => (fun v9 : ((fun v10 : set => ((and ((In v10) v1)) ((and ((and (((PNoEq_ v10) v2) v3)) (not (v2 v10)))) (v3 v10)))) v8) => (((((v6 v8) (((andEL ((In v8) v1)) ((and ((and (((PNoEq_ v8) v2) v3)) (not (v2 v8)))) (v3 v8))) v9)) (((andEL (((PNoEq_ v8) v2) v3)) (not (v2 v8))) (((andEL ((and (((PNoEq_ v8) v2) v3)) (not (v2 v8)))) (v3 v8)) (((andER ((In v8) v1)) ((and ((and (((PNoEq_ v8) v2) v3)) (not (v2 v8)))) (v3 v8))) v9)))) (((andER (((PNoEq_ v8) v2) v3)) (not (v2 v8))) (((andEL ((and (((PNoEq_ v8) v2) v3)) (not (v2 v8)))) (v3 v8)) (((andER ((In v8) v1)) ((and ((and (((PNoEq_ v8) v2) v3)) (not (v2 v8)))) (v3 v8))) v9)))) (((andER ((and (((PNoEq_ v8) v2) v3)) (not (v2 v8)))) (v3 v8)) (((andER ((In v8) v1)) ((and ((and (((PNoEq_ v8) v2) v3)) (not (v2 v8)))) (v3 v8))) v9))))))))))))
```

## PNoLt_irref_ (#480)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12048 : set, (forall x12049 : (set -> Prop), (not (((PNoLt_ x12048) x12049) x12049))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 (PNoLt_ _b0 _b1 _b1)) (PNoLt_E_ _b0 _b1 _b1 _b2 meg_False (λ (: _b3 set) (λ (: _b4 (In _b3 _b0)) (λ (: _b5 (PNoEq_ _b3 _b1 _b1)) (λ (: _b6 (meg_not (_b1 _b3))) (λ (: _b7 (_b1 _b3)) (_b6 _b7))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : (((PNoLt_ v1) v2) v2) => ((((((PNoLt_E_ v1) v2) v2) v3) False) (fun v4 : set => (fun v5 : ((In v4) v1) => (fun v6 : (((PNoEq_ v4) v2) v2) => (fun v7 : (not (v2 v4)) => (fun v8 : (v2 v4) => (v7 v8))))))))))
```

## PNoLtI1 (#484)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12134 : set, (forall x12135 : set, (forall x12136 : (set -> Prop), (forall x12137 : (set -> Prop), ((((PNoLt_ ((binintersect x12134) x12135)) x12136) x12137) -> ((((PNoLt x12134) x12136) x12135) x12137))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set Prop)) (λ (: _b3 (-> set Prop)) (λ (: _b4 (PNoLt_ (binintersect _b0 _b1) _b2 _b3)) (λ (: _b5 Prop) (λ (: _b6 (-> (meg_or (PNoLt_ (binintersect _b0 _b1) _b2 _b3) (meg_and (meg_and (In _b0 _b1) (PNoEq_ _b0 _b2 _b3)) (_b3 _b0))) _b5)) (λ (: _b7 (-> (meg_and (meg_and (In _b1 _b0) (PNoEq_ _b1 _b2 _b3)) (meg_not (_b2 _b1))) _b5)) (_b6 (λ (: _b8 Prop) (λ (: _b9 (-> (PNoLt_ (binintersect _b0 _b1) _b2 _b3) _b8)) (λ (: _b10 (-> (meg_and (meg_and (In _b0 _b1) (PNoEq_ _b0 _b2 _b3)) (_b3 _b0)) _b8)) (_b9 _b4)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> Prop) => (fun v4 : (set -> Prop) => (fun v5 : (((PNoLt_ ((binintersect v1) v2)) v3) v4) => (fun v6 : Prop => (fun v7 : (((or (((PNoLt_ ((binintersect v1) v2)) v3) v4)) ((and ((and ((In v1) v2)) (((PNoEq_ v1) v3) v4))) (v4 v1))) -> v6) => (fun v8 : (((and ((and ((In v2) v1)) (((PNoEq_ v2) v3) v4))) (not (v3 v2))) -> v6) => (v7 (fun v9 : Prop => (fun v10 : ((((PNoLt_ ((binintersect v1) v2)) v3) v4) -> v9) => (fun v11 : (((and ((and ((In v1) v2)) (((PNoEq_ v1) v3) v4))) (v4 v1)) -> v9) => (v10 v5)))))))))))))
```

## PNoLtI2 (#485)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12143 : set, (forall x12144 : set, (forall x12145 : (set -> Prop), (forall x12146 : (set -> Prop), (((In x12143) x12144) -> ((((PNoEq_ x12143) x12145) x12146) -> ((x12146 x12143) -> ((((PNoLt x12143) x12145) x12144) x12146))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set Prop)) (λ (: _b3 (-> set Prop)) (λ (: _b4 (In _b0 _b1)) (λ (: _b5 (PNoEq_ _b0 _b2 _b3)) (λ (: _b6 (_b3 _b0)) (λ (: _b7 Prop) (λ (: _b8 (-> (meg_or (PNoLt_ (binintersect _b0 _b1) _b2 _b3) (meg_and (meg_and (In _b0 _b1) (PNoEq_ _b0 _b2 _b3)) (_b3 _b0))) _b7)) (λ (: _b9 (-> (meg_and (meg_and (In _b1 _b0) (PNoEq_ _b1 _b2 _b3)) (meg_not (_b2 _b1))) _b7)) (_b8 (λ (: _b10 Prop) (λ (: _b11 (-> (PNoLt_ (binintersect _b0 _b1) _b2 _b3) _b10)) (λ (: _b12 (-> (meg_and (meg_and (In _b0 _b1) (PNoEq_ _b0 _b2 _b3)) (_b3 _b0)) _b10)) (_b12 (andI (meg_and (In _b0 _b1) (PNoEq_ _b0 _b2 _b3)) (_b3 _b0) (andI (In _b0 _b1) (PNoEq_ _b0 _b2 _b3) _b4 _b5) _b6))))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> Prop) => (fun v4 : (set -> Prop) => (fun v5 : ((In v1) v2) => (fun v6 : (((PNoEq_ v1) v3) v4) => (fun v7 : (v4 v1) => (fun v8 : Prop => (fun v9 : (((or (((PNoLt_ ((binintersect v1) v2)) v3) v4)) ((and ((and ((In v1) v2)) (((PNoEq_ v1) v3) v4))) (v4 v1))) -> v8) => (fun v10 : (((and ((and ((In v2) v1)) (((PNoEq_ v2) v3) v4))) (not (v3 v2))) -> v8) => (v9 (fun v11 : Prop => (fun v12 : ((((PNoLt_ ((binintersect v1) v2)) v3) v4) -> v11) => (fun v13 : (((and ((and ((In v1) v2)) (((PNoEq_ v1) v3) v4))) (v4 v1)) -> v11) => (v13 ((((andI ((and ((In v1) v2)) (((PNoEq_ v1) v3) v4))) (v4 v1)) ((((andI ((In v1) v2)) (((PNoEq_ v1) v3) v4)) v5) v6)) v7))))))))))))))))
```

## PNoLtI3 (#486)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12154 : set, (forall x12155 : set, (forall x12156 : (set -> Prop), (forall x12157 : (set -> Prop), (((In x12155) x12154) -> ((((PNoEq_ x12155) x12156) x12157) -> ((not (x12156 x12155)) -> ((((PNoLt x12154) x12156) x12155) x12157))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set Prop)) (λ (: _b3 (-> set Prop)) (λ (: _b4 (In _b1 _b0)) (λ (: _b5 (PNoEq_ _b1 _b2 _b3)) (λ (: _b6 (meg_not (_b2 _b1))) (λ (: _b7 Prop) (λ (: _b8 (-> (meg_or (PNoLt_ (binintersect _b0 _b1) _b2 _b3) (meg_and (meg_and (In _b0 _b1) (PNoEq_ _b0 _b2 _b3)) (_b3 _b0))) _b7)) (λ (: _b9 (-> (meg_and (meg_and (In _b1 _b0) (PNoEq_ _b1 _b2 _b3)) (meg_not (_b2 _b1))) _b7)) (_b9 (and3I (In _b1 _b0) (PNoEq_ _b1 _b2 _b3) (meg_not (_b2 _b1)) _b4 _b5 _b6))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> Prop) => (fun v4 : (set -> Prop) => (fun v5 : ((In v2) v1) => (fun v6 : (((PNoEq_ v2) v3) v4) => (fun v7 : (not (v3 v2)) => (fun v8 : Prop => (fun v9 : (((or (((PNoLt_ ((binintersect v1) v2)) v3) v4)) ((and ((and ((In v1) v2)) (((PNoEq_ v1) v3) v4))) (v4 v1))) -> v8) => (fun v10 : (((and ((and ((In v2) v1)) (((PNoEq_ v2) v3) v4))) (not (v3 v2))) -> v8) => (v10 ((((((and3I ((In v2) v1)) (((PNoEq_ v2) v3) v4)) (not (v3 v2))) v5) v6) v7))))))))))))
```

## PNoLeI1 (#494)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12487 : set, (forall x12488 : set, (forall x12489 : (set -> Prop), (forall x12490 : (set -> Prop), (((((PNoLt x12487) x12489) x12488) x12490) -> ((((PNoLe x12487) x12489) x12488) x12490))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (-> set Prop)) (λ (: _b3 (-> set Prop)) (λ (: _b4 (PNoLt _b0 _b2 _b1 _b3)) (λ (: _b5 Prop) (λ (: _b6 (-> (PNoLt _b0 _b2 _b1 _b3) _b5)) (λ (: _b7 (-> (meg_and (eq set _b0 _b1) (PNoEq_ _b0 _b2 _b3)) _b5)) (_b6 _b4)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (set -> Prop) => (fun v4 : (set -> Prop) => (fun v5 : ((((PNoLt v1) v3) v2) v4) => (fun v6 : Prop => (fun v7 : (((((PNoLt v1) v3) v2) v4) -> v6) => (fun v8 : (((and (((eq set) v1) v2)) (((PNoEq_ v1) v3) v4)) -> v6) => (v7 v5)))))))))
```

## PNoLeI2 (#495)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12496 : set, (forall x12497 : (set -> Prop), (forall x12498 : (set -> Prop), ((((PNoEq_ x12496) x12497) x12498) -> ((((PNoLe x12496) x12497) x12496) x12498)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 (-> set Prop)) (λ (: _b3 (PNoEq_ _b0 _b1 _b2)) (λ (: _b4 Prop) (λ (: _b5 (-> (PNoLt _b0 _b1 _b0 _b2) _b4)) (λ (: _b6 (-> (meg_and (eq set _b0 _b0) (PNoEq_ _b0 _b1 _b2)) _b4)) (_b6 (andI (eq set _b0 _b0) (PNoEq_ _b0 _b1 _b2) (λ (: _b7 (-> set (-> set Prop))) (λ (: _b8 (_b7 _b0 _b0)) _b8)) _b3)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : (set -> Prop) => (fun v4 : (((PNoEq_ v1) v2) v3) => (fun v5 : Prop => (fun v6 : (((((PNoLt v1) v2) v1) v3) -> v5) => (fun v7 : (((and (((eq set) v1) v1)) (((PNoEq_ v1) v2) v3)) -> v5) => (v7 ((((andI (((eq set) v1) v1)) (((PNoEq_ v1) v2) v3)) (fun v8 : (set -> (set -> Prop)) => (fun v9 : ((v8 v1) v1) => v9))) v4)))))))))
```

## PNoLe_ref (#496)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12505 : set, (forall x12506 : (set -> Prop), ((((PNoLe x12505) x12506) x12505) x12506)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (PNoLeI2 _b0 _b1 _b1 (PNoEq_ref_ _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => ((((PNoLeI2 v1) v2) v2) ((PNoEq_ref_ v1) v2))))
```

## PNoEq_rel_strict_imv (#517)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x12925 : (set -> ((set -> Prop) -> Prop)), (forall x12926 : (set -> ((set -> Prop) -> Prop)), (forall x12927 : set, ((ordinal x12927) -> (forall x12928 : (set -> Prop), (forall x12929 : (set -> Prop), ((((PNoEq_ x12927) x12928) x12929) -> (((((PNo_rel_strict_imv x12925) x12926) x12927) x12928) -> ((((PNo_rel_strict_imv x12925) x12926) x12927) x12929)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set (-> (-> set Prop) Prop))) (λ (: _b1 (-> set (-> (-> set Prop) Prop))) (λ (: _b2 set) (λ (: _b3 (ordinal _b2)) (λ (: _b4 (-> set Prop)) (λ (: _b5 (-> set Prop)) (λ (: _b6 (PNoEq_ _b2 _b4 _b5)) (λ (: _b7 (PNo_rel_strict_imv _b0 _b1 _b2 _b4)) (andI (PNo_rel_strict_upperbd _b0 _b2 _b5) (PNo_rel_strict_lowerbd _b1 _b2 _b5) (PNoEq_rel_strict_upperbd _b0 _b2 _b3 _b4 _b5 _b6 (andEL (PNo_rel_strict_upperbd _b0 _b2 _b4) (PNo_rel_strict_lowerbd _b1 _b2 _b4) _b7)) (PNoEq_rel_strict_lowerbd _b1 _b2 _b3 _b4 _b5 _b6 (andER (PNo_rel_strict_upperbd _b0 _b2 _b4) (PNo_rel_strict_lowerbd _b1 _b2 _b4) _b7)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> ((set -> Prop) -> Prop)) => (fun v2 : (set -> ((set -> Prop) -> Prop)) => (fun v3 : set => (fun v4 : (ordinal v3) => (fun v5 : (set -> Prop) => (fun v6 : (set -> Prop) => (fun v7 : (((PNoEq_ v3) v5) v6) => (fun v8 : ((((PNo_rel_strict_imv v1) v2) v3) v5) => ((((andI (((PNo_rel_strict_upperbd v1) v3) v6)) (((PNo_rel_strict_lowerbd v2) v3) v6)) (((((((PNoEq_rel_strict_upperbd v1) v3) v4) v5) v6) v7) (((andEL (((PNo_rel_strict_upperbd v1) v3) v5)) (((PNo_rel_strict_lowerbd v2) v3) v5)) v8))) (((((((PNoEq_rel_strict_lowerbd v2) v3) v4) v5) v6) v7) (((andER (((PNo_rel_strict_upperbd v1) v3) v5)) (((PNo_rel_strict_lowerbd v2) v3) v5)) v8)))))))))))
```

## PNo_lenbdd_strict_imv_split (#527)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x14515 : (set -> ((set -> Prop) -> Prop)), (forall x14516 : (set -> ((set -> Prop) -> Prop)), (forall x14517 : set, ((ordinal x14517) -> (((PNo_lenbdd x14517) x14515) -> (((PNo_lenbdd x14517) x14516) -> (forall x14518 : (set -> Prop), (((((PNo_rel_strict_imv x14515) x14516) x14517) x14518) -> ((((PNo_rel_strict_split_imv x14515) x14516) x14517) x14518)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set (-> (-> set Prop) Prop))) (λ (: _b1 (-> set (-> (-> set Prop) Prop))) (λ (: _b2 set) (λ (: _b3 (ordinal _b2)) (λ (: _b4 (PNo_lenbdd _b2 _b0)) (λ (: _b5 (PNo_lenbdd _b2 _b1)) (λ (: _b6 (-> set Prop)) (λ (: _b7 (PNo_rel_strict_imv _b0 _b1 _b2 _b6)) (andI (PNo_rel_strict_imv _b0 _b1 (ordsucc _b2) (λ (: _b8 set) (meg_and (_b6 _b8) (neq set _b8 _b2)))) (PNo_rel_strict_imv _b0 _b1 (ordsucc _b2) (λ (: _b8 set) (meg_or (_b6 _b8) (eq set _b8 _b2)))) (PNo_lenbdd_strict_imv_extend0 _b0 _b1 _b2 _b3 _b4 _b5 _b6 _b7) (PNo_lenbdd_strict_imv_extend1 _b0 _b1 _b2 _b3 _b4 _b5 _b6 _b7))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> ((set -> Prop) -> Prop)) => (fun v2 : (set -> ((set -> Prop) -> Prop)) => (fun v3 : set => (fun v4 : (ordinal v3) => (fun v5 : ((PNo_lenbdd v3) v1) => (fun v6 : ((PNo_lenbdd v3) v2) => (fun v7 : (set -> Prop) => (fun v8 : ((((PNo_rel_strict_imv v1) v2) v3) v7) => ((((andI ((((PNo_rel_strict_imv v1) v2) (ordsucc v3)) (fun v9 : set => ((and (v7 v9)) (((neq set) v9) v3))))) ((((PNo_rel_strict_imv v1) v2) (ordsucc v3)) (fun v10 : set => ((or (v7 v10)) (((eq set) v10) v3))))) ((((((((PNo_lenbdd_strict_imv_extend0 v1) v2) v3) v4) v5) v6) v7) v8)) ((((((((PNo_lenbdd_strict_imv_extend1 v1) v2) v3) v4) v5) v6) v7) v8))))))))))
```

## PNo_bd_pred (#547)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15246 : (set -> ((set -> Prop) -> Prop)), (forall x15247 : (set -> ((set -> Prop) -> Prop)), (((PNoLt_pwise x15246) x15247) -> (forall x15248 : set, ((ordinal x15248) -> (((PNo_lenbdd x15248) x15246) -> (((PNo_lenbdd x15248) x15247) -> ((((PNo_least_rep x15246) x15247) ((PNo_bd x15246) x15247)) ((PNo_pred x15246) x15247)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set (-> (-> set Prop) Prop))) (λ (: _b1 (-> set (-> (-> set Prop) Prop))) (λ (: _b2 (PNoLt_pwise _b0 _b1)) (λ (: _b3 set) (λ (: _b4 (ordinal _b3)) (λ (: _b5 (PNo_lenbdd _b3 _b0)) (λ (: _b6 (PNo_lenbdd _b3 _b1)) (andEL (PNo_least_rep _b0 _b1 (PNo_bd _b0 _b1) (PNo_pred _b0 _b1)) (∀ (: _b7 set) (-> (nIn _b7 (PNo_bd _b0 _b1)) (meg_not ((PNo_pred _b0 _b1) _b7)))) (PNo_bd_pred_lem _b0 _b1 _b2 _b3 _b4 _b5 _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> ((set -> Prop) -> Prop)) => (fun v2 : (set -> ((set -> Prop) -> Prop)) => (fun v3 : ((PNoLt_pwise v1) v2) => (fun v4 : set => (fun v5 : (ordinal v4) => (fun v6 : ((PNo_lenbdd v4) v1) => (fun v7 : ((PNo_lenbdd v4) v2) => (((andEL ((((PNo_least_rep v1) v2) ((PNo_bd v1) v2)) ((PNo_pred v1) v2))) (forall v8 : set, (((nIn v8) ((PNo_bd v1) v2)) -> (not (((PNo_pred v1) v2) v8))))) (((((((PNo_bd_pred_lem v1) v2) v3) v4) v5) v6) v7)))))))))
```

## not_ordinal_Sing1 (#550)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (not (ordinal (Sing (ordsucc Empty))))
```
Proof (MeTTa):
```
(λ (: _b0 (ordinal (Sing (ordsucc meg_Empty)))) (not_TransSet_Sing1 (andEL (TransSet (Sing (ordsucc meg_Empty))) (∀ (: _b1 set) (-> (In _b1 (Sing (ordsucc meg_Empty))) (TransSet _b1))) _b0)))
```
Proof (Lean):
```lean
exact (fun v1 : (ordinal (Sing (ordsucc Empty))) => (not_TransSet_Sing1 (((andEL (TransSet (Sing (ordsucc Empty)))) (forall v2 : set, (((In v2) (Sing (ordsucc Empty))) -> (TransSet v2)))) v1)))
```

## tagged_notin_ordinal (#552)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15302 : set, (forall x15303 : set, ((ordinal x15302) -> ((nIn ((fun x15304 : set => ((SetAdjoin x15304) (Sing (ordsucc Empty)))) x15303)) x15302))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (ordinal _b0)) (λ (: _b3 (In ((λ (: _b3 set) (SetAdjoin _b3 (Sing (ordsucc meg_Empty)))) _b1) _b0)) (tagged_not_ordinal _b1 (ordinal_Hered _b0 _b2 ((λ (: _b4 set) (SetAdjoin _b4 (Sing (ordsucc meg_Empty)))) _b1) _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (ordinal v1) => (fun v4 : ((In ((fun v5 : set => ((SetAdjoin v5) (Sing (ordsucc Empty)))) v2)) v1) => ((tagged_not_ordinal v2) ((((ordinal_Hered v1) v3) ((fun v6 : set => ((SetAdjoin v6) (Sing (ordsucc Empty)))) v2)) v4))))))
```

## SNo_SNo (#565)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15680 : set, ((ordinal x15680) -> (forall x15681 : set, (((SNo_ x15680) x15681) -> (SNo x15681)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ordinal _b0)) (λ (: _b2 set) (λ (: _b3 (SNo_ _b0 _b2)) (λ (: _b4 Prop) (λ (: _b5 (∀ (: _b5 set) (-> ((λ (: _b6 set) (meg_and (ordinal _b6) (SNo_ _b6 _b2))) _b5) _b4))) (_b5 _b0 (andI (ordinal _b0) (SNo_ _b0 _b2) _b1 _b3))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ordinal v1) => (fun v3 : set => (fun v4 : ((SNo_ v1) v3) => (fun v5 : Prop => (fun v6 : (forall v7 : set, (((fun v8 : set => ((and (ordinal v8)) ((SNo_ v8) v3))) v7) -> v5)) => ((v6 v1) ((((andI (ordinal v1)) ((SNo_ v1) v3)) v2) v4))))))))
```

## SNoLev_uniq (#568)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15745 : set, (forall x15746 : set, (forall x15747 : set, ((ordinal x15746) -> ((ordinal x15747) -> (((SNo_ x15746) x15745) -> (((SNo_ x15747) x15745) -> (((eq set) x15746) x15747))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (ordinal _b1)) (λ (: _b4 (ordinal _b2)) (λ (: _b5 (SNo_ _b1 _b0)) (λ (: _b6 (SNo_ _b2 _b0)) (set_ext _b1 _b2 (SNoLev_uniq_Subq _b0 _b1 _b2 _b3 _b4 _b5 _b6) (SNoLev_uniq_Subq _b0 _b2 _b1 _b4 _b3 _b6 _b5)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (ordinal v2) => (fun v5 : (ordinal v3) => (fun v6 : ((SNo_ v2) v1) => (fun v7 : ((SNo_ v3) v1) => ((((set_ext v2) v3) (((((((SNoLev_uniq_Subq v1) v2) v3) v4) v5) v6) v7)) (((((((SNoLev_uniq_Subq v1) v3) v2) v5) v4) v7) v6)))))))))
```

## SNoLev_ordinal (#570)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15759 : set, ((SNo x15759) -> (ordinal (SNoLev x15759))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (andEL (ordinal (SNoLev _b0)) (SNo_ (SNoLev _b0) _b0) (SNoLev_prop _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (((andEL (ordinal (SNoLev v1))) ((SNo_ (SNoLev v1)) v1)) ((SNoLev_prop v1) v2))))
```

## SNoLev_ (#571)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15764 : set, ((SNo x15764) -> ((SNo_ (SNoLev x15764)) x15764)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (andER (ordinal (SNoLev _b0)) (SNo_ (SNoLev _b0) _b0) (SNoLev_prop _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (((andER (ordinal (SNoLev v1))) ((SNo_ (SNoLev v1)) v1)) ((SNoLev_prop v1) v2))))
```

## SNo_PSNo_eta (#572)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15769 : set, ((SNo x15769) -> (((eq set) x15769) ((PSNo (SNoLev x15769)) (fun x15770 : set => ((In x15770) x15769))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (SNo_PSNo_eta_ (SNoLev _b0) _b0 (andEL (ordinal (SNoLev _b0)) (SNo_ (SNoLev _b0) _b0) (SNoLev_prop _b0 _b1)) (andER (ordinal (SNoLev _b0)) (SNo_ (SNoLev _b0) _b0) (SNoLev_prop _b0 _b1)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => ((((SNo_PSNo_eta_ (SNoLev v1)) v1) (((andEL (ordinal (SNoLev v1))) ((SNo_ (SNoLev v1)) v1)) ((SNoLev_prop v1) v2))) (((andER (ordinal (SNoLev v1))) ((SNo_ (SNoLev v1)) v1)) ((SNoLev_prop v1) v2)))))
```

## SNoEq_I (#576)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15851 : set, (forall x15852 : set, (forall x15853 : set, ((forall x15854 : set, (((In x15854) x15851) -> ((iff ((In x15854) x15852)) ((In x15854) x15853)))) -> (((SNoEq_ x15851) x15852) x15853)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (∀ (: _b3 set) (-> (In _b3 _b0) (iff (In _b3 _b1) (In _b3 _b2))))) (λ (: _b4 set) (λ (: _b5 (In _b4 _b0)) (iffI ((λ (: _b6 set) (In _b6 _b1)) _b4) ((λ (: _b6 set) (In _b6 _b2)) _b4) (λ (: _b6 ((λ (: _b6 set) (In _b6 _b1)) _b4)) (iffEL (In _b4 _b1) (In _b4 _b2) (_b3 _b4 _b5) _b6)) (λ (: _b6 ((λ (: _b6 set) (In _b6 _b2)) _b4)) (iffER (In _b4 _b1) (In _b4 _b2) (_b3 _b4 _b5) _b6)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (forall v5 : set, (((In v5) v1) -> ((iff ((In v5) v2)) ((In v5) v3)))) => (fun v6 : set => (fun v7 : ((In v6) v1) => ((((iffI ((fun v8 : set => ((In v8) v2)) v6)) ((fun v9 : set => ((In v9) v3)) v6)) (fun v10 : ((fun v11 : set => ((In v11) v2)) v6) => ((((iffEL ((In v6) v2)) ((In v6) v3)) ((v4 v6) v7)) v10))) (fun v12 : ((fun v13 : set => ((In v13) v3)) v6) => ((((iffER ((In v6) v2)) ((In v6) v3)) ((v4 v6) v7)) v12)))))))))
```

## SNoLtLe (#580)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15884 : set, (forall x15885 : set, (((SNoLt x15884) x15885) -> ((SNoLe x15884) x15885))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNoLt _b0 _b1)) (λ (: _b3 Prop) (λ (: _b4 (-> (PNoLt (SNoLev _b0) (λ (: _b4 set) (In _b4 _b0)) (SNoLev _b1) (λ (: _b4 set) (In _b4 _b1))) _b3)) (λ (: _b5 (-> (meg_and (eq set (SNoLev _b0) (SNoLev _b1)) (PNoEq_ (SNoLev _b0) (λ (: _b5 set) (In _b5 _b0)) (λ (: _b5 set) (In _b5 _b1)))) _b3)) (_b4 _b2)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((SNoLt v1) v2) => (fun v4 : Prop => (fun v5 : (((((PNoLt (SNoLev v1)) (fun v6 : set => ((In v6) v1))) (SNoLev v2)) (fun v7 : set => ((In v7) v2))) -> v4) => (fun v8 : (((and (((eq set) (SNoLev v1)) (SNoLev v2))) (((PNoEq_ (SNoLev v1)) (fun v9 : set => ((In v9) v1))) (fun v10 : set => ((In v10) v2)))) -> v4) => (v5 v3)))))))
```

## SNoEq_sym_ (#582)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15910 : set, (forall x15911 : set, (forall x15912 : set, ((((SNoEq_ x15910) x15911) x15912) -> (((SNoEq_ x15910) x15912) x15911)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNoEq_ _b0 _b1 _b2)) (PNoEq_sym_ _b0 (λ (: _b4 set) (In _b4 _b1)) (λ (: _b4 set) (In _b4 _b2)) _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (((SNoEq_ v1) v2) v3) => ((((PNoEq_sym_ v1) (fun v5 : set => ((In v5) v2))) (fun v6 : set => ((In v6) v3))) v4)))))
```

## SNoEq_tra_ (#583)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x15918 : set, (forall x15919 : set, (forall x15920 : set, (forall x15921 : set, ((((SNoEq_ x15918) x15919) x15920) -> ((((SNoEq_ x15918) x15920) x15921) -> (((SNoEq_ x15918) x15919) x15921)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 (SNoEq_ _b0 _b1 _b2)) (λ (: _b5 (SNoEq_ _b0 _b2 _b3)) (PNoEq_tra_ _b0 (λ (: _b6 set) (In _b6 _b1)) (λ (: _b6 set) (In _b6 _b2)) (λ (: _b6 set) (In _b6 _b3)) _b4 _b5)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : set => (fun v5 : (((SNoEq_ v1) v2) v3) => (fun v6 : (((SNoEq_ v1) v3) v4) => ((((((PNoEq_tra_ v1) (fun v7 : set => ((In v7) v2))) (fun v8 : set => ((In v8) v3))) (fun v9 : set => ((In v9) v4))) v5) v6)))))))
```

## SNoLtI2 (#585)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x16032 : set, (forall x16033 : set, (((In (SNoLev x16032)) (SNoLev x16033)) -> ((((SNoEq_ (SNoLev x16032)) x16032) x16033) -> (((In (SNoLev x16032)) x16033) -> ((SNoLt x16032) x16033))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In (SNoLev _b0) (SNoLev _b1))) (λ (: _b3 (SNoEq_ (SNoLev _b0) _b0 _b1)) (λ (: _b4 (In (SNoLev _b0) _b1)) (PNoLtI2 (SNoLev _b0) (SNoLev _b1) (λ (: _b5 set) (In _b5 _b0)) (λ (: _b5 set) (In _b5 _b1)) _b2 _b3 _b4))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In (SNoLev v1)) (SNoLev v2)) => (fun v4 : (((SNoEq_ (SNoLev v1)) v1) v2) => (fun v5 : ((In (SNoLev v1)) v2) => (((((((PNoLtI2 (SNoLev v1)) (SNoLev v2)) (fun v6 : set => ((In v6) v1))) (fun v7 : set => ((In v7) v2))) v3) v4) v5))))))
```

## SNoLtI3 (#586)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x16041 : set, (forall x16042 : set, (((In (SNoLev x16042)) (SNoLev x16041)) -> ((((SNoEq_ (SNoLev x16042)) x16041) x16042) -> (((nIn (SNoLev x16042)) x16041) -> ((SNoLt x16041) x16042))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In (SNoLev _b1) (SNoLev _b0))) (λ (: _b3 (SNoEq_ (SNoLev _b1) _b0 _b1)) (λ (: _b4 (nIn (SNoLev _b1) _b0)) (PNoLtI3 (SNoLev _b0) (SNoLev _b1) (λ (: _b5 set) (In _b5 _b0)) (λ (: _b5 set) (In _b5 _b1)) _b2 _b3 (λ (: _b5 ((λ (: _b5 set) (In _b5 _b0)) (SNoLev _b1))) (_b4 _b5))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In (SNoLev v2)) (SNoLev v1)) => (fun v4 : (((SNoEq_ (SNoLev v2)) v1) v2) => (fun v5 : ((nIn (SNoLev v2)) v1) => (((((((PNoLtI3 (SNoLev v1)) (SNoLev v2)) (fun v6 : set => ((In v6) v1))) (fun v7 : set => ((In v7) v2))) v3) v4) (fun v8 : ((fun v9 : set => ((In v9) v1)) (SNoLev v2)) => (v5 v8))))))))
```

## SNoLt_irref (#587)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x16050 : set, (not ((SNoLt x16050) x16050)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNoLt _b0 _b0)) (PNoLt_irref (SNoLev _b0) (λ (: _b2 set) (In _b2 _b0)) _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((SNoLt v1) v1) => (((PNoLt_irref (SNoLev v1)) (fun v3 : set => ((In v3) v1))) v2)))
```

## SNoLe_ref (#591)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x16105 : set, ((SNoLe x16105) x16105))
```
Proof (MeTTa):
```
(λ (: _b0 set) (orIR (PNoLt (SNoLev _b0) (λ (: _b1 set) (In _b1 _b0)) (SNoLev _b0) (λ (: _b1 set) (In _b1 _b0))) (meg_and (eq set (SNoLev _b0) (SNoLev _b0)) (PNoEq_ (SNoLev _b0) (λ (: _b1 set) (In _b1 _b0)) (λ (: _b1 set) (In _b1 _b0)))) (andI (eq set (SNoLev _b0) (SNoLev _b0)) (PNoEq_ (SNoLev _b0) (λ (: _b1 set) (In _b1 _b0)) (λ (: _b1 set) (In _b1 _b0))) (λ (: _b1 (-> set (-> set Prop))) (λ (: _b2 (_b1 (SNoLev _b0) (SNoLev _b0))) _b2)) (PNoEq_ref_ (SNoLev _b0) (λ (: _b1 set) (In _b1 _b0))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (((orIR ((((PNoLt (SNoLev v1)) (fun v2 : set => ((In v2) v1))) (SNoLev v1)) (fun v3 : set => ((In v3) v1)))) ((and (((eq set) (SNoLev v1)) (SNoLev v1))) (((PNoEq_ (SNoLev v1)) (fun v4 : set => ((In v4) v1))) (fun v5 : set => ((In v5) v1))))) ((((andI (((eq set) (SNoLev v1)) (SNoLev v1))) (((PNoEq_ (SNoLev v1)) (fun v6 : set => ((In v6) v1))) (fun v7 : set => ((In v7) v1)))) (fun v8 : (set -> (set -> Prop)) => (fun v9 : ((v8 (SNoLev v1)) (SNoLev v1)) => v9))) ((PNoEq_ref_ (SNoLev v1)) (fun v10 : set => ((In v10) v1))))))
```

## SNoCutP_L_0 (#603)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17241 : set, ((forall x17242 : set, (((In x17242) x17241) -> (SNo x17242))) -> ((SNoCutP x17241) Empty)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (∀ (: _b1 set) (-> (In _b1 _b0) (SNo _b1)))) (andI (meg_and (∀ (: _b2 set) (-> (In _b2 _b0) (SNo _b2))) (∀ (: _b2 set) (-> (In _b2 meg_Empty) (SNo _b2)))) (∀ (: _b2 set) (-> (In _b2 _b0) (∀ (: _b4 set) (-> (In _b4 meg_Empty) (SNoLt _b2 _b4))))) (andI (∀ (: _b2 set) (-> (In _b2 _b0) (SNo _b2))) (∀ (: _b2 set) (-> (In _b2 meg_Empty) (SNo _b2))) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (_b1 _b2 _b3))) (λ (: _b2 set) (λ (: _b3 (In _b2 meg_Empty)) (λ (: _b4 Prop) (λ (: _b5 (∀ (: _b5 set) (-> ((λ (: _b6 set) (meg_and (ordinal _b6) (SNo_ _b6 _b2))) _b5) _b4))) (EmptyE _b2 _b3 _b4)))))) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 set) (λ (: _b5 (In _b4 meg_Empty)) (_b1 _b2 _b3 (SNoLt _b2 _b4) (λ (: _b6 set) (λ (: _b7 ((λ (: _b7 set) (meg_and (ordinal _b7) (SNo_ _b7 _b2))) _b6)) (λ (: _b8 Prop) (λ (: _b9 (-> (meg_or (PNoLt_ (binintersect (SNoLev _b2) (SNoLev _b4)) (λ (: _b9 set) (In _b9 _b2)) (λ (: _b9 set) (In _b9 _b4))) (meg_and (meg_and (In (SNoLev _b2) (SNoLev _b4)) (PNoEq_ (SNoLev _b2) (λ (: _b9 set) (In _b9 _b2)) (λ (: _b9 set) (In _b9 _b4)))) ((λ (: _b9 set) (In _b9 _b4)) (SNoLev _b2)))) _b8)) (λ (: _b10 (-> (meg_and (meg_and (In (SNoLev _b4) (SNoLev _b2)) (PNoEq_ (SNoLev _b4) (λ (: _b10 set) (In _b10 _b2)) (λ (: _b10 set) (In _b10 _b4)))) (meg_not ((λ (: _b10 set) (In _b10 _b2)) (SNoLev _b4)))) _b8)) (EmptyE _b4 _b5 _b8))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (forall v3 : set, (((In v3) v1) -> (SNo v3))) => ((((andI ((and (forall v4 : set, (((In v4) v1) -> (SNo v4)))) (forall v5 : set, (((In v5) Empty) -> (SNo v5))))) (forall v6 : set, (((In v6) v1) -> (forall v7 : set, (((In v7) Empty) -> ((SNoLt v6) v7)))))) ((((andI (forall v8 : set, (((In v8) v1) -> (SNo v8)))) (forall v9 : set, (((In v9) Empty) -> (SNo v9)))) (fun v10 : set => (fun v11 : ((In v10) v1) => ((v2 v10) v11)))) (fun v12 : set => (fun v13 : ((In v12) Empty) => (fun v14 : Prop => (fun v15 : (forall v16 : set, (((fun v17 : set => ((and (ordinal v17)) ((SNo_ v17) v12))) v16) -> v14)) => (((EmptyE v12) v13) v14))))))) (fun v18 : set => (fun v19 : ((In v18) v1) => (fun v20 : set => (fun v21 : ((In v20) Empty) => ((((v2 v18) v19) ((SNoLt v18) v20)) (fun v22 : set => (fun v23 : ((fun v24 : set => ((and (ordinal v24)) ((SNo_ v24) v18))) v22) => (fun v25 : Prop => (fun v26 : (((or (((PNoLt_ ((binintersect (SNoLev v18)) (SNoLev v20))) (fun v27 : set => ((In v27) v18))) (fun v28 : set => ((In v28) v20)))) ((and ((and ((In (SNoLev v18)) (SNoLev v20))) (((PNoEq_ (SNoLev v18)) (fun v29 : set => ((In v29) v18))) (fun v30 : set => ((In v30) v20))))) ((fun v31 : set => ((In v31) v20)) (SNoLev v18)))) -> v25) => (fun v32 : (((and ((and ((In (SNoLev v20)) (SNoLev v18))) (((PNoEq_ (SNoLev v20)) (fun v33 : set => ((In v33) v18))) (fun v34 : set => ((In v34) v20))))) (not ((fun v35 : set => ((In v35) v18)) (SNoLev v20)))) -> v25) => (((EmptyE v20) v21) v25))))))))))))))
```

## SNoCutP_0_0 (#604)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((SNoCutP Empty) Empty)
```
Proof (MeTTa):
```
(SNoCutP_L_0 meg_Empty (λ (: _b0 set) (λ (: _b1 (In _b0 meg_Empty)) (λ (: _b2 Prop) (λ (: _b3 (∀ (: _b3 set) (-> ((λ (: _b4 set) (meg_and (ordinal _b4) (SNo_ _b4 _b0))) _b3) _b2))) (EmptyE _b0 _b1 _b2))))))
```
Proof (Lean):
```lean
exact ((SNoCutP_L_0 Empty) (fun v1 : set => (fun v2 : ((In v1) Empty) => (fun v3 : Prop => (fun v4 : (forall v5 : set, (((fun v6 : set => ((and (ordinal v6)) ((SNo_ v6) v1))) v5) -> v3)) => (((EmptyE v1) v2) v3))))))
```

## SNoS_I2 (#608)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17291 : set, (forall x17292 : set, ((SNo x17291) -> ((SNo x17292) -> (((In (SNoLev x17291)) (SNoLev x17292)) -> ((In x17291) (SNoS_ (SNoLev x17292))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (λ (: _b4 (In (SNoLev _b0) (SNoLev _b1))) (SNoS_I (SNoLev _b1) (andEL (ordinal (SNoLev _b1)) (SNo_ (SNoLev _b1) _b1) (SNoLev_prop _b1 _b3)) _b0 (SNoLev _b0) _b4 (andER (ordinal (SNoLev _b0)) (SNo_ (SNoLev _b0) _b0) (SNoLev_prop _b0 _b2))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => (fun v5 : ((In (SNoLev v1)) (SNoLev v2)) => ((((((SNoS_I (SNoLev v2)) (((andEL (ordinal (SNoLev v2))) ((SNo_ (SNoLev v2)) v2)) ((SNoLev_prop v2) v4))) v1) (SNoLev v1)) v5) (((andER (ordinal (SNoLev v1))) ((SNo_ (SNoLev v1)) v1)) ((SNoLev_prop v1) v3))))))))
```

## SNoL_SNoS (#621)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17453 : set, ((SNo x17453) -> (forall x17454 : set, (((In x17454) (SNoL x17453)) -> ((In x17454) (SNoS_ (SNoLev x17453)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 (SNoL _b0))) (SNoL_SNoS_ _b0 _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : set => (fun v4 : ((In v3) (SNoL v1)) => (((SNoL_SNoS_ v1) v3) v4)))))
```

## SNoR_SNoS (#622)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17462 : set, ((SNo x17462) -> (forall x17463 : set, (((In x17463) (SNoR x17462)) -> ((In x17463) (SNoS_ (SNoLev x17462)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 (SNoR _b0))) (SNoR_SNoS_ _b0 _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : set => (fun v4 : ((In v3) (SNoR v1)) => (((SNoR_SNoS_ v1) v3) v4)))))
```

## SNoCutP_SNo_SNoCut (#626)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17563 : set, (forall x17564 : set, (((SNoCutP x17563) x17564) -> (SNo ((SNoCut x17563) x17564)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNoCutP _b0 _b1)) (SNoCutP_SNoCut_impred _b0 _b1 _b2 (SNo (SNoCut _b0 _b1)) (λ (: _b3 (SNo (SNoCut _b0 _b1))) (λ (: _b4 (In (SNoLev (SNoCut _b0 _b1)) (ordsucc (binunion (famunion _b0 (λ (: _b4 set) (ordsucc (SNoLev _b4)))) (famunion _b1 (λ (: _b4 set) (ordsucc (SNoLev _b4)))))))) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 _b0) (SNoLt _b5 (SNoCut _b0 _b1))))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b1) (SNoLt (SNoCut _b0 _b1) _b6)))) (λ (: _b7 (∀ (: _b7 set) (-> (SNo _b7) (-> (∀ (: _b9 set) (-> (In _b9 _b0) (SNoLt _b9 _b7))) (-> (∀ (: _b10 set) (-> (In _b10 _b1) (SNoLt _b7 _b10))) (meg_and (Subq (SNoLev (SNoCut _b0 _b1)) (SNoLev _b7)) (SNoEq_ (SNoLev (SNoCut _b0 _b1)) (SNoCut _b0 _b1) _b7))))))) _b3)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((SNoCutP v1) v2) => (((((SNoCutP_SNoCut_impred v1) v2) v3) (SNo ((SNoCut v1) v2))) (fun v4 : (SNo ((SNoCut v1) v2)) => (fun v5 : ((In (SNoLev ((SNoCut v1) v2))) (ordsucc ((binunion ((famunion v1) (fun v6 : set => (ordsucc (SNoLev v6))))) ((famunion v2) (fun v7 : set => (ordsucc (SNoLev v7))))))) => (fun v8 : (forall v9 : set, (((In v9) v1) -> ((SNoLt v9) ((SNoCut v1) v2)))) => (fun v10 : (forall v11 : set, (((In v11) v2) -> ((SNoLt ((SNoCut v1) v2)) v11))) => (fun v12 : (forall v13 : set, ((SNo v13) -> ((forall v14 : set, (((In v14) v1) -> ((SNoLt v14) v13))) -> ((forall v15 : set, (((In v15) v2) -> ((SNoLt v13) v15))) -> ((and ((Subq (SNoLev ((SNoCut v1) v2))) (SNoLev v13))) (((SNoEq_ (SNoLev ((SNoCut v1) v2))) ((SNoCut v1) v2)) v13)))))) => v4)))))))))
```

## SNoCutP_SNoCut_L (#627)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17592 : set, (forall x17593 : set, (((SNoCutP x17592) x17593) -> (forall x17594 : set, (((In x17594) x17592) -> ((SNoLt x17594) ((SNoCut x17592) x17593)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNoCutP _b0 _b1)) (λ (: _b3 set) (λ (: _b4 (In _b3 _b0)) (andER (meg_and (SNo (SNoCut _b0 _b1)) (In (SNoLev (SNoCut _b0 _b1)) (ordsucc (binunion (famunion _b0 (λ (: _b5 set) (ordsucc (SNoLev _b5)))) (famunion _b1 (λ (: _b5 set) (ordsucc (SNoLev _b5)))))))) (∀ (: _b5 set) (-> (In _b5 _b0) (SNoLt _b5 (SNoCut _b0 _b1)))) (andEL (meg_and (meg_and (SNo (SNoCut _b0 _b1)) (In (SNoLev (SNoCut _b0 _b1)) (ordsucc (binunion (famunion _b0 (λ (: _b5 set) (ordsucc (SNoLev _b5)))) (famunion _b1 (λ (: _b5 set) (ordsucc (SNoLev _b5)))))))) (∀ (: _b5 set) (-> (In _b5 _b0) (SNoLt _b5 (SNoCut _b0 _b1))))) (∀ (: _b5 set) (-> (In _b5 _b1) (SNoLt (SNoCut _b0 _b1) _b5))) (andEL (meg_and (meg_and (meg_and (SNo (SNoCut _b0 _b1)) (In (SNoLev (SNoCut _b0 _b1)) (ordsucc (binunion (famunion _b0 (λ (: _b5 set) (ordsucc (SNoLev _b5)))) (famunion _b1 (λ (: _b5 set) (ordsucc (SNoLev _b5)))))))) (∀ (: _b5 set) (-> (In _b5 _b0) (SNoLt _b5 (SNoCut _b0 _b1))))) (∀ (: _b5 set) (-> (In _b5 _b1) (SNoLt (SNoCut _b0 _b1) _b5)))) (∀ (: _b5 set) (-> (SNo _b5) (-> (∀ (: _b7 set) (-> (In _b7 _b0) (SNoLt _b7 _b5))) (-> (∀ (: _b8 set) (-> (In _b8 _b1) (SNoLt _b5 _b8))) (meg_and (Subq (SNoLev (SNoCut _b0 _b1)) (SNoLev _b5)) (SNoEq_ (SNoLev (SNoCut _b0 _b1)) (SNoCut _b0 _b1) _b5)))))) (SNoCutP_SNoCut _b0 _b1 _b2))) _b3 _b4))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((SNoCutP v1) v2) => (fun v4 : set => (fun v5 : ((In v4) v1) => (((((andER ((and (SNo ((SNoCut v1) v2))) ((In (SNoLev ((SNoCut v1) v2))) (ordsucc ((binunion ((famunion v1) (fun v6 : set => (ordsucc (SNoLev v6))))) ((famunion v2) (fun v7 : set => (ordsucc (SNoLev v7))))))))) (forall v8 : set, (((In v8) v1) -> ((SNoLt v8) ((SNoCut v1) v2))))) (((andEL ((and ((and (SNo ((SNoCut v1) v2))) ((In (SNoLev ((SNoCut v1) v2))) (ordsucc ((binunion ((famunion v1) (fun v9 : set => (ordsucc (SNoLev v9))))) ((famunion v2) (fun v10 : set => (ordsucc (SNoLev v10))))))))) (forall v11 : set, (((In v11) v1) -> ((SNoLt v11) ((SNoCut v1) v2)))))) (forall v12 : set, (((In v12) v2) -> ((SNoLt ((SNoCut v1) v2)) v12)))) (((andEL ((and ((and ((and (SNo ((SNoCut v1) v2))) ((In (SNoLev ((SNoCut v1) v2))) (ordsucc ((binunion ((famunion v1) (fun v13 : set => (ordsucc (SNoLev v13))))) ((famunion v2) (fun v14 : set => (ordsucc (SNoLev v14))))))))) (forall v15 : set, (((In v15) v1) -> ((SNoLt v15) ((SNoCut v1) v2)))))) (forall v16 : set, (((In v16) v2) -> ((SNoLt ((SNoCut v1) v2)) v16))))) (forall v17 : set, ((SNo v17) -> ((forall v18 : set, (((In v18) v1) -> ((SNoLt v18) v17))) -> ((forall v19 : set, (((In v19) v2) -> ((SNoLt v17) v19))) -> ((and ((Subq (SNoLev ((SNoCut v1) v2))) (SNoLev v17))) (((SNoEq_ (SNoLev ((SNoCut v1) v2))) ((SNoCut v1) v2)) v17))))))) (((SNoCutP_SNoCut v1) v2) v3)))) v4) v5))))))
```

## SNoCutP_SNoCut_R (#628)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17621 : set, (forall x17622 : set, (((SNoCutP x17621) x17622) -> (forall x17623 : set, (((In x17623) x17622) -> ((SNoLt ((SNoCut x17621) x17622)) x17623))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNoCutP _b0 _b1)) (λ (: _b3 set) (λ (: _b4 (In _b3 _b1)) (andER (meg_and (meg_and (SNo (SNoCut _b0 _b1)) (In (SNoLev (SNoCut _b0 _b1)) (ordsucc (binunion (famunion _b0 (λ (: _b5 set) (ordsucc (SNoLev _b5)))) (famunion _b1 (λ (: _b5 set) (ordsucc (SNoLev _b5)))))))) (∀ (: _b5 set) (-> (In _b5 _b0) (SNoLt _b5 (SNoCut _b0 _b1))))) (∀ (: _b5 set) (-> (In _b5 _b1) (SNoLt (SNoCut _b0 _b1) _b5))) (andEL (meg_and (meg_and (meg_and (SNo (SNoCut _b0 _b1)) (In (SNoLev (SNoCut _b0 _b1)) (ordsucc (binunion (famunion _b0 (λ (: _b5 set) (ordsucc (SNoLev _b5)))) (famunion _b1 (λ (: _b5 set) (ordsucc (SNoLev _b5)))))))) (∀ (: _b5 set) (-> (In _b5 _b0) (SNoLt _b5 (SNoCut _b0 _b1))))) (∀ (: _b5 set) (-> (In _b5 _b1) (SNoLt (SNoCut _b0 _b1) _b5)))) (∀ (: _b5 set) (-> (SNo _b5) (-> (∀ (: _b7 set) (-> (In _b7 _b0) (SNoLt _b7 _b5))) (-> (∀ (: _b8 set) (-> (In _b8 _b1) (SNoLt _b5 _b8))) (meg_and (Subq (SNoLev (SNoCut _b0 _b1)) (SNoLev _b5)) (SNoEq_ (SNoLev (SNoCut _b0 _b1)) (SNoCut _b0 _b1) _b5)))))) (SNoCutP_SNoCut _b0 _b1 _b2)) _b3 _b4))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((SNoCutP v1) v2) => (fun v4 : set => (fun v5 : ((In v4) v2) => (((((andER ((and ((and (SNo ((SNoCut v1) v2))) ((In (SNoLev ((SNoCut v1) v2))) (ordsucc ((binunion ((famunion v1) (fun v6 : set => (ordsucc (SNoLev v6))))) ((famunion v2) (fun v7 : set => (ordsucc (SNoLev v7))))))))) (forall v8 : set, (((In v8) v1) -> ((SNoLt v8) ((SNoCut v1) v2)))))) (forall v9 : set, (((In v9) v2) -> ((SNoLt ((SNoCut v1) v2)) v9)))) (((andEL ((and ((and ((and (SNo ((SNoCut v1) v2))) ((In (SNoLev ((SNoCut v1) v2))) (ordsucc ((binunion ((famunion v1) (fun v10 : set => (ordsucc (SNoLev v10))))) ((famunion v2) (fun v11 : set => (ordsucc (SNoLev v11))))))))) (forall v12 : set, (((In v12) v1) -> ((SNoLt v12) ((SNoCut v1) v2)))))) (forall v13 : set, (((In v13) v2) -> ((SNoLt ((SNoCut v1) v2)) v13))))) (forall v14 : set, ((SNo v14) -> ((forall v15 : set, (((In v15) v1) -> ((SNoLt v15) v14))) -> ((forall v16 : set, (((In v16) v2) -> ((SNoLt v14) v16))) -> ((and ((Subq (SNoLev ((SNoCut v1) v2))) (SNoLev v14))) (((SNoEq_ (SNoLev ((SNoCut v1) v2))) ((SNoCut v1) v2)) v14))))))) (((SNoCutP_SNoCut v1) v2) v3))) v4) v5))))))
```

## SNoCutP_SNoCut_fst (#629)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17644 : set, (forall x17645 : set, (((SNoCutP x17644) x17645) -> (forall x17646 : set, ((SNo x17646) -> ((forall x17647 : set, (((In x17647) x17644) -> ((SNoLt x17647) x17646))) -> ((forall x17648 : set, (((In x17648) x17645) -> ((SNoLt x17646) x17648))) -> ((and ((Subq (SNoLev ((SNoCut x17644) x17645))) (SNoLev x17646))) (((SNoEq_ (SNoLev ((SNoCut x17644) x17645))) ((SNoCut x17644) x17645)) x17646)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNoCutP _b0 _b1)) (λ (: _b3 set) (λ (: _b4 (SNo _b3)) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 _b0) (SNoLt _b5 _b3)))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 _b1) (SNoLt _b3 _b6)))) (andER (meg_and (meg_and (meg_and (SNo (SNoCut _b0 _b1)) (In (SNoLev (SNoCut _b0 _b1)) (ordsucc (binunion (famunion _b0 (λ (: _b7 set) (ordsucc (SNoLev _b7)))) (famunion _b1 (λ (: _b7 set) (ordsucc (SNoLev _b7)))))))) (∀ (: _b7 set) (-> (In _b7 _b0) (SNoLt _b7 (SNoCut _b0 _b1))))) (∀ (: _b7 set) (-> (In _b7 _b1) (SNoLt (SNoCut _b0 _b1) _b7)))) (∀ (: _b7 set) (-> (SNo _b7) (-> (∀ (: _b9 set) (-> (In _b9 _b0) (SNoLt _b9 _b7))) (-> (∀ (: _b10 set) (-> (In _b10 _b1) (SNoLt _b7 _b10))) (meg_and (Subq (SNoLev (SNoCut _b0 _b1)) (SNoLev _b7)) (SNoEq_ (SNoLev (SNoCut _b0 _b1)) (SNoCut _b0 _b1) _b7)))))) (SNoCutP_SNoCut _b0 _b1 (_b4 (SNoCutP _b0 _b1) (λ (: _b7 set) (λ (: _b8 ((λ (: _b8 set) (meg_and (ordinal _b8) (SNo_ _b8 _b3))) _b7)) _b2)))) _b3 _b4 (λ (: _b7 set) (λ (: _b8 (In _b7 _b0)) (_b5 _b7 _b8))) (λ (: _b7 set) (λ (: _b8 (In _b7 _b1)) (_b6 _b7 _b8)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((SNoCutP v1) v2) => (fun v4 : set => (fun v5 : (SNo v4) => (fun v6 : (forall v7 : set, (((In v7) v1) -> ((SNoLt v7) v4))) => (fun v8 : (forall v9 : set, (((In v9) v2) -> ((SNoLt v4) v9))) => (((((((andER ((and ((and ((and (SNo ((SNoCut v1) v2))) ((In (SNoLev ((SNoCut v1) v2))) (ordsucc ((binunion ((famunion v1) (fun v10 : set => (ordsucc (SNoLev v10))))) ((famunion v2) (fun v11 : set => (ordsucc (SNoLev v11))))))))) (forall v12 : set, (((In v12) v1) -> ((SNoLt v12) ((SNoCut v1) v2)))))) (forall v13 : set, (((In v13) v2) -> ((SNoLt ((SNoCut v1) v2)) v13))))) (forall v14 : set, ((SNo v14) -> ((forall v15 : set, (((In v15) v1) -> ((SNoLt v15) v14))) -> ((forall v16 : set, (((In v16) v2) -> ((SNoLt v14) v16))) -> ((and ((Subq (SNoLev ((SNoCut v1) v2))) (SNoLev v14))) (((SNoEq_ (SNoLev ((SNoCut v1) v2))) ((SNoCut v1) v2)) v14))))))) (((SNoCutP_SNoCut v1) v2) ((v5 ((SNoCutP v1) v2)) (fun v17 : set => (fun v18 : ((fun v19 : set => ((and (ordinal v19)) ((SNo_ v19) v4))) v17) => v3))))) v4) v5) (fun v20 : set => (fun v21 : ((In v20) v1) => ((v6 v20) v21)))) (fun v22 : set => (fun v23 : ((In v22) v2) => ((v8 v22) v23)))))))))))
```

## ordinal_SNo (#637)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x18008 : set, ((ordinal x18008) -> (SNo x18008)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ordinal _b0)) (SNo_SNo _b0 _b1 _b0 (ordinal_SNo_ _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ordinal v1) => ((((SNo_SNo v1) v2) v1) ((ordinal_SNo_ v1) v2))))
```

## nat_p_SNo (#642)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x18086 : set, ((nat_p x18086) -> (SNo x18086)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (nat_p _b0)) (ordinal_SNo _b0 (nat_p_ordinal _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (nat_p v1) => ((ordinal_SNo v1) ((nat_p_ordinal v1) v2))))
```

## omega_SNo (#643)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x18089 : set, (((In x18089) omega) -> (SNo x18089)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 omega)) (ordinal_SNo _b0 (ordinal_Hered omega omega_ordinal _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) omega) => ((ordinal_SNo v1) ((((ordinal_Hered omega) omega_ordinal) v1) v2))))
```

## SNo_0 (#650)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (SNo Empty)
```
Proof (MeTTa):
```
(ordinal_SNo meg_Empty ordinal_Empty)
```
Proof (Lean):
```lean
exact ((ordinal_SNo Empty) ordinal_Empty)
```

## SNo_1 (#651)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (SNo (ordsucc Empty))
```
Proof (MeTTa):
```
(ordinal_SNo (ordsucc meg_Empty) ordinal_1)
```
Proof (Lean):
```lean
exact ((ordinal_SNo (ordsucc Empty)) ordinal_1)
```

## SNo_2 (#652)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (SNo (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(ordinal_SNo (ordsucc (ordsucc meg_Empty)) ordinal_2)
```
Proof (Lean):
```lean
exact ((ordinal_SNo (ordsucc (ordsucc Empty))) ordinal_2)
```

## SNoLev_0 (#653)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((eq set) (SNoLev Empty)) Empty)
```
Proof (MeTTa):
```
(ordinal_SNoLev meg_Empty ordinal_Empty)
```
Proof (Lean):
```lean
exact ((ordinal_SNoLev Empty) ordinal_Empty)
```

## SNoR_0 (#656)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((eq set) (SNoR Empty)) Empty)
```
Proof (MeTTa):
```
(ordinal_SNoR meg_Empty ordinal_Empty)
```
Proof (Lean):
```lean
exact ((ordinal_SNoR Empty) ordinal_Empty)
```

## SNoR_1 (#658)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((eq set) (SNoR (ordsucc Empty))) Empty)
```
Proof (MeTTa):
```
(ordinal_SNoR (ordsucc meg_Empty) ordinal_1)
```
Proof (Lean):
```lean
exact ((ordinal_SNoR (ordsucc Empty)) ordinal_1)
```

## SNo_eps_1 (#680)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (SNo (eps_ (ordsucc Empty)))
```
Proof (MeTTa):
```
(SNo_eps_ (ordsucc meg_Empty) (nat_p_omega (ordsucc meg_Empty) nat_1))
```
Proof (Lean):
```lean
exact ((SNo_eps_ (ordsucc Empty)) ((nat_p_omega (ordsucc Empty)) nat_1))
```

## SNo_omega (#706)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (SNo omega)
```
Proof (MeTTa):
```
(ordinal_SNo omega omega_ordinal)
```
Proof (Lean):
```lean
exact ((ordinal_SNo omega) omega_ordinal)
```

## SNoLt_0_1 (#707)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((SNoLt Empty) (ordsucc Empty))
```
Proof (MeTTa):
```
(ordinal_In_SNoLt (ordsucc meg_Empty) ordinal_1 meg_Empty (ordsuccI2 meg_Empty))
```
Proof (Lean):
```lean
exact ((((ordinal_In_SNoLt (ordsucc Empty)) ordinal_1) Empty) (ordsuccI2 Empty))
```

## SNoLt_0_2 (#708)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((SNoLt Empty) (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(ordinal_In_SNoLt (ordsucc (ordsucc meg_Empty)) ordinal_2 meg_Empty In_0_2)
```
Proof (Lean):
```lean
exact ((((ordinal_In_SNoLt (ordsucc (ordsucc Empty))) ordinal_2) Empty) In_0_2)
```

## SNoLt_1_2 (#709)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((SNoLt (ordsucc Empty)) (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(ordinal_In_SNoLt (ordsucc (ordsucc meg_Empty)) ordinal_2 (ordsucc meg_Empty) (ordsuccI2 (ordsucc meg_Empty)))
```
Proof (Lean):
```lean
exact ((((ordinal_In_SNoLt (ordsucc (ordsucc Empty))) ordinal_2) (ordsucc Empty)) (ordsuccI2 (ordsucc Empty)))
```

## SNo_minus_SNo (#719)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x21084 : set, ((SNo x21084) -> (SNo (minus_SNo x21084))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (andEL (SNo (minus_SNo _b0)) (∀ (: _b2 set) (-> (In _b2 (SNoL _b0)) (SNoLt (minus_SNo _b0) (minus_SNo _b2)))) (andEL (meg_and (SNo (minus_SNo _b0)) (∀ (: _b2 set) (-> (In _b2 (SNoL _b0)) (SNoLt (minus_SNo _b0) (minus_SNo _b2))))) (∀ (: _b2 set) (-> (In _b2 (SNoR _b0)) (SNoLt (minus_SNo _b2) (minus_SNo _b0)))) (andEL (meg_and (meg_and (SNo (minus_SNo _b0)) (∀ (: _b2 set) (-> (In _b2 (SNoL _b0)) (SNoLt (minus_SNo _b0) (minus_SNo _b2))))) (∀ (: _b2 set) (-> (In _b2 (SNoR _b0)) (SNoLt (minus_SNo _b2) (minus_SNo _b0))))) (SNoCutP (Repl (SNoR _b0) (λ (: _b2 set) (minus_SNo _b2))) (Repl (SNoL _b0) (λ (: _b2 set) (minus_SNo _b2)))) (minus_SNo_prop1 _b0 _b1))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (((andEL (SNo (minus_SNo v1))) (forall v3 : set, (((In v3) (SNoL v1)) -> ((SNoLt (minus_SNo v1)) (minus_SNo v3))))) (((andEL ((and (SNo (minus_SNo v1))) (forall v4 : set, (((In v4) (SNoL v1)) -> ((SNoLt (minus_SNo v1)) (minus_SNo v4)))))) (forall v5 : set, (((In v5) (SNoR v1)) -> ((SNoLt (minus_SNo v5)) (minus_SNo v1))))) (((andEL ((and ((and (SNo (minus_SNo v1))) (forall v6 : set, (((In v6) (SNoL v1)) -> ((SNoLt (minus_SNo v1)) (minus_SNo v6)))))) (forall v7 : set, (((In v7) (SNoR v1)) -> ((SNoLt (minus_SNo v7)) (minus_SNo v1)))))) ((SNoCutP ((Repl (SNoR v1)) (fun v8 : set => (minus_SNo v8)))) ((Repl (SNoL v1)) (fun v9 : set => (minus_SNo v9))))) ((minus_SNo_prop1 v1) v2))))))
```

## minus_SNo_SNoCutP (#722)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x21162 : set, ((SNo x21162) -> ((SNoCutP ((Repl (SNoR x21162)) (fun x21163 : set => (minus_SNo x21163)))) ((Repl (SNoL x21162)) (fun x21164 : set => (minus_SNo x21164))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (andER (meg_and (meg_and (SNo (minus_SNo _b0)) (∀ (: _b2 set) (-> (In _b2 (SNoL _b0)) (SNoLt (minus_SNo _b0) (minus_SNo _b2))))) (∀ (: _b2 set) (-> (In _b2 (SNoR _b0)) (SNoLt (minus_SNo _b2) (minus_SNo _b0))))) (SNoCutP (Repl (SNoR _b0) (λ (: _b2 set) (minus_SNo _b2))) (Repl (SNoL _b0) (λ (: _b2 set) (minus_SNo _b2)))) (minus_SNo_prop1 _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (((andER ((and ((and (SNo (minus_SNo v1))) (forall v3 : set, (((In v3) (SNoL v1)) -> ((SNoLt (minus_SNo v1)) (minus_SNo v3)))))) (forall v4 : set, (((In v4) (SNoR v1)) -> ((SNoLt (minus_SNo v4)) (minus_SNo v1)))))) ((SNoCutP ((Repl (SNoR v1)) (fun v5 : set => (minus_SNo v5)))) ((Repl (SNoL v1)) (fun v6 : set => (minus_SNo v6))))) ((minus_SNo_prop1 v1) v2))))
```

## minus_SNoCut_eq (#731)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x21752 : set, (forall x21753 : set, (((SNoCutP x21752) x21753) -> (((eq set) (minus_SNo ((SNoCut x21752) x21753))) ((SNoCut ((Repl x21753) (fun x21754 : set => (minus_SNo x21754)))) ((Repl x21752) (fun x21755 : set => (minus_SNo x21755))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNoCutP _b0 _b1)) (minus_SNoCut_eq_lem (SNoCut _b0 _b1) (SNoCutP_SNo_SNoCut _b0 _b1 _b2) _b0 _b1 _b2 (set_ext (SNoCut _b0 _b1) (SNoCut _b0 _b1) (λ (: _b3 set) (λ (: _b4 (In _b3 (SNoCut _b0 _b1))) _b4)) (λ (: _b3 set) (λ (: _b4 (In _b3 (SNoCut _b0 _b1))) _b4)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((SNoCutP v1) v2) => ((((((minus_SNoCut_eq_lem ((SNoCut v1) v2)) (((SNoCutP_SNo_SNoCut v1) v2) v3)) v1) v2) v3) ((((set_ext ((SNoCut v1) v2)) ((SNoCut v1) v2)) (fun v4 : set => (fun v5 : ((In v4) ((SNoCut v1) v2)) => v5))) (fun v6 : set => (fun v7 : ((In v6) ((SNoCut v1) v2)) => v7)))))))
```

## minus_SNo_SNoS_omega (#735)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x21792 : set, (((In x21792) (SNoS_ omega)) -> ((In (minus_SNo x21792)) (SNoS_ omega))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 (SNoS_ omega))) (minus_SNo_SNoS_ omega omega_ordinal _b0 _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) (SNoS_ omega)) => ((((minus_SNo_SNoS_ omega) omega_ordinal) v1) v2)))
```

## SNo_add_SNo (#740)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x22653 : set, (forall x22654 : set, ((SNo x22653) -> ((SNo x22654) -> (SNo ((add_SNo x22653) x22654))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (andEL (SNo (add_SNo _b0 _b1)) (∀ (: _b4 set) (-> (In _b4 (SNoL _b0)) (SNoLt (add_SNo _b4 _b1) (add_SNo _b0 _b1)))) (andEL (meg_and (SNo (add_SNo _b0 _b1)) (∀ (: _b4 set) (-> (In _b4 (SNoL _b0)) (SNoLt (add_SNo _b4 _b1) (add_SNo _b0 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoR _b0)) (SNoLt (add_SNo _b0 _b1) (add_SNo _b4 _b1)))) (andEL (meg_and (meg_and (SNo (add_SNo _b0 _b1)) (∀ (: _b4 set) (-> (In _b4 (SNoL _b0)) (SNoLt (add_SNo _b4 _b1) (add_SNo _b0 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoR _b0)) (SNoLt (add_SNo _b0 _b1) (add_SNo _b4 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoL _b1)) (SNoLt (add_SNo _b0 _b4) (add_SNo _b0 _b1)))) (andEL (meg_and (meg_and (meg_and (SNo (add_SNo _b0 _b1)) (∀ (: _b4 set) (-> (In _b4 (SNoL _b0)) (SNoLt (add_SNo _b4 _b1) (add_SNo _b0 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoR _b0)) (SNoLt (add_SNo _b0 _b1) (add_SNo _b4 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoL _b1)) (SNoLt (add_SNo _b0 _b4) (add_SNo _b0 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoR _b1)) (SNoLt (add_SNo _b0 _b1) (add_SNo _b0 _b4)))) (andEL (meg_and (meg_and (meg_and (meg_and (SNo (add_SNo _b0 _b1)) (∀ (: _b4 set) (-> (In _b4 (SNoL _b0)) (SNoLt (add_SNo _b4 _b1) (add_SNo _b0 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoR _b0)) (SNoLt (add_SNo _b0 _b1) (add_SNo _b4 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoL _b1)) (SNoLt (add_SNo _b0 _b4) (add_SNo _b0 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoR _b1)) (SNoLt (add_SNo _b0 _b1) (add_SNo _b0 _b4))))) (SNoCutP (binunion (Repl (SNoL _b0) (λ (: _b4 set) (add_SNo _b4 _b1))) (Repl (SNoL _b1) (λ (: _b4 set) (add_SNo _b0 _b4)))) (binunion (Repl (SNoR _b0) (λ (: _b4 set) (add_SNo _b4 _b1))) (Repl (SNoR _b1) (λ (: _b4 set) (add_SNo _b0 _b4))))) (add_SNo_prop1 _b0 _b1 _b2 _b3))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => (((andEL (SNo ((add_SNo v1) v2))) (forall v5 : set, (((In v5) (SNoL v1)) -> ((SNoLt ((add_SNo v5) v2)) ((add_SNo v1) v2))))) (((andEL ((and (SNo ((add_SNo v1) v2))) (forall v6 : set, (((In v6) (SNoL v1)) -> ((SNoLt ((add_SNo v6) v2)) ((add_SNo v1) v2)))))) (forall v7 : set, (((In v7) (SNoR v1)) -> ((SNoLt ((add_SNo v1) v2)) ((add_SNo v7) v2))))) (((andEL ((and ((and (SNo ((add_SNo v1) v2))) (forall v8 : set, (((In v8) (SNoL v1)) -> ((SNoLt ((add_SNo v8) v2)) ((add_SNo v1) v2)))))) (forall v9 : set, (((In v9) (SNoR v1)) -> ((SNoLt ((add_SNo v1) v2)) ((add_SNo v9) v2)))))) (forall v10 : set, (((In v10) (SNoL v2)) -> ((SNoLt ((add_SNo v1) v10)) ((add_SNo v1) v2))))) (((andEL ((and ((and ((and (SNo ((add_SNo v1) v2))) (forall v11 : set, (((In v11) (SNoL v1)) -> ((SNoLt ((add_SNo v11) v2)) ((add_SNo v1) v2)))))) (forall v12 : set, (((In v12) (SNoR v1)) -> ((SNoLt ((add_SNo v1) v2)) ((add_SNo v12) v2)))))) (forall v13 : set, (((In v13) (SNoL v2)) -> ((SNoLt ((add_SNo v1) v13)) ((add_SNo v1) v2)))))) (forall v14 : set, (((In v14) (SNoR v2)) -> ((SNoLt ((add_SNo v1) v2)) ((add_SNo v1) v14))))) (((andEL ((and ((and ((and ((and (SNo ((add_SNo v1) v2))) (forall v15 : set, (((In v15) (SNoL v1)) -> ((SNoLt ((add_SNo v15) v2)) ((add_SNo v1) v2)))))) (forall v16 : set, (((In v16) (SNoR v1)) -> ((SNoLt ((add_SNo v1) v2)) ((add_SNo v16) v2)))))) (forall v17 : set, (((In v17) (SNoL v2)) -> ((SNoLt ((add_SNo v1) v17)) ((add_SNo v1) v2)))))) (forall v18 : set, (((In v18) (SNoR v2)) -> ((SNoLt ((add_SNo v1) v2)) ((add_SNo v1) v18)))))) ((SNoCutP ((binunion ((Repl (SNoL v1)) (fun v19 : set => ((add_SNo v19) v2)))) ((Repl (SNoL v2)) (fun v20 : set => ((add_SNo v1) v20))))) ((binunion ((Repl (SNoR v1)) (fun v21 : set => ((add_SNo v21) v2)))) ((Repl (SNoR v2)) (fun v22 : set => ((add_SNo v1) v22)))))) ((((add_SNo_prop1 v1) v2) v3) v4))))))))))
```

## add_SNo_SNoCutP (#752)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x23027 : set, (forall x23028 : set, ((SNo x23027) -> ((SNo x23028) -> ((SNoCutP ((binunion ((Repl (SNoL x23027)) (fun x23029 : set => ((add_SNo x23029) x23028)))) ((Repl (SNoL x23028)) (fun x23030 : set => ((add_SNo x23027) x23030))))) ((binunion ((Repl (SNoR x23027)) (fun x23031 : set => ((add_SNo x23031) x23028)))) ((Repl (SNoR x23028)) (fun x23032 : set => ((add_SNo x23027) x23032)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (andER (meg_and (meg_and (meg_and (meg_and (SNo (add_SNo _b0 _b1)) (∀ (: _b4 set) (-> (In _b4 (SNoL _b0)) (SNoLt (add_SNo _b4 _b1) (add_SNo _b0 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoR _b0)) (SNoLt (add_SNo _b0 _b1) (add_SNo _b4 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoL _b1)) (SNoLt (add_SNo _b0 _b4) (add_SNo _b0 _b1))))) (∀ (: _b4 set) (-> (In _b4 (SNoR _b1)) (SNoLt (add_SNo _b0 _b1) (add_SNo _b0 _b4))))) (SNoCutP (binunion (Repl (SNoL _b0) (λ (: _b4 set) (add_SNo _b4 _b1))) (Repl (SNoL _b1) (λ (: _b4 set) (add_SNo _b0 _b4)))) (binunion (Repl (SNoR _b0) (λ (: _b4 set) (add_SNo _b4 _b1))) (Repl (SNoR _b1) (λ (: _b4 set) (add_SNo _b0 _b4))))) (add_SNo_prop1 _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => (((andER ((and ((and ((and ((and (SNo ((add_SNo v1) v2))) (forall v5 : set, (((In v5) (SNoL v1)) -> ((SNoLt ((add_SNo v5) v2)) ((add_SNo v1) v2)))))) (forall v6 : set, (((In v6) (SNoR v1)) -> ((SNoLt ((add_SNo v1) v2)) ((add_SNo v6) v2)))))) (forall v7 : set, (((In v7) (SNoL v2)) -> ((SNoLt ((add_SNo v1) v7)) ((add_SNo v1) v2)))))) (forall v8 : set, (((In v8) (SNoR v2)) -> ((SNoLt ((add_SNo v1) v2)) ((add_SNo v1) v8)))))) ((SNoCutP ((binunion ((Repl (SNoL v1)) (fun v9 : set => ((add_SNo v9) v2)))) ((Repl (SNoL v2)) (fun v10 : set => ((add_SNo v1) v10))))) ((binunion ((Repl (SNoR v1)) (fun v11 : set => ((add_SNo v11) v2)))) ((Repl (SNoR v2)) (fun v12 : set => ((add_SNo v1) v12)))))) ((((add_SNo_prop1 v1) v2) v3) v4))))))
```

## add_SNo_minus_SNo_prop2 (#793)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x25416 : set, (forall x25417 : set, ((SNo x25416) -> ((SNo x25417) -> (((eq set) ((add_SNo x25416) ((add_SNo (minus_SNo x25416)) x25417))) x25417)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (add_SNo_minus_L2' _b0 _b1 _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => ((((add_SNo_minus_L2' v1) v2) v3) v4)))))
```

## add_SNo_minus_Lt12b3 (#820)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x26036 : set, (forall x26037 : set, (forall x26038 : set, (forall x26039 : set, (forall x26040 : set, (forall x26041 : set, ((SNo x26036) -> ((SNo x26037) -> ((SNo x26038) -> ((SNo x26039) -> ((SNo x26040) -> ((SNo x26041) -> (((SNoLt ((add_SNo x26036) ((add_SNo x26037) x26041))) ((add_SNo x26039) ((add_SNo x26040) x26038))) -> ((SNoLt ((add_SNo x26036) ((add_SNo x26037) (minus_SNo x26038)))) ((add_SNo x26039) ((add_SNo x26040) (minus_SNo x26041)))))))))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 set) (λ (: _b5 set) (λ (: _b6 (SNo _b0)) (λ (: _b7 (SNo _b1)) (λ (: _b8 (SNo _b2)) (λ (: _b9 (SNo _b3)) (λ (: _b10 (SNo _b4)) (λ (: _b11 (SNo _b5)) (λ (: _b12 (SNoLt (add_SNo _b0 (add_SNo _b1 _b5)) (add_SNo _b3 (add_SNo _b4 _b2)))) (add_SNo_minus_Lt_lem _b0 _b1 _b2 _b3 _b4 _b5 _b6 _b7 _b8 _b9 _b10 _b11 _b12))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : set => (fun v5 : set => (fun v6 : set => (fun v7 : (SNo v1) => (fun v8 : (SNo v2) => (fun v9 : (SNo v3) => (fun v10 : (SNo v4) => (fun v11 : (SNo v5) => (fun v12 : (SNo v6) => (fun v13 : ((SNoLt ((add_SNo v1) ((add_SNo v2) v6))) ((add_SNo v4) ((add_SNo v5) v3))) => (((((((((((((add_SNo_minus_Lt_lem v1) v2) v3) v4) v5) v6) v7) v8) v9) v10) v11) v12) v13))))))))))))))
```

## pos_abs_SNo (#827)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x26130 : set, (((SNoLt Empty) x26130) -> (((eq set) (abs_SNo x26130)) x26130)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNoLt meg_Empty _b0)) (nonneg_abs_SNo _b0 (SNoLtLe meg_Empty _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((SNoLt Empty) v1) => ((nonneg_abs_SNo v1) (((SNoLtLe Empty) v1) v2))))
```

## SNo_mul_SNo (#836)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x28165 : set, (forall x28166 : set, ((SNo x28165) -> ((SNo x28166) -> (SNo ((mul_SNo x28165) x28166))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (mul_SNo_prop_1 _b0 _b2 _b1 _b3 (SNo (mul_SNo _b0 _b1)) (λ (: _b4 (SNo (mul_SNo _b0 _b1))) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 (SNoL _b0)) (∀ (: _b7 set) (-> (In _b7 (SNoL _b1)) (SNoLt (add_SNo (mul_SNo _b5 _b1) (mul_SNo _b0 _b7)) (add_SNo (mul_SNo _b0 _b1) (mul_SNo _b5 _b7)))))))) (λ (: _b6 (∀ (: _b6 set) (-> (In _b6 (SNoR _b0)) (∀ (: _b8 set) (-> (In _b8 (SNoR _b1)) (SNoLt (add_SNo (mul_SNo _b6 _b1) (mul_SNo _b0 _b8)) (add_SNo (mul_SNo _b0 _b1) (mul_SNo _b6 _b8)))))))) (λ (: _b7 (∀ (: _b7 set) (-> (In _b7 (SNoL _b0)) (∀ (: _b9 set) (-> (In _b9 (SNoR _b1)) (SNoLt (add_SNo (mul_SNo _b0 _b1) (mul_SNo _b7 _b9)) (add_SNo (mul_SNo _b7 _b1) (mul_SNo _b0 _b9)))))))) (λ (: _b8 (∀ (: _b8 set) (-> (In _b8 (SNoR _b0)) (∀ (: _b10 set) (-> (In _b10 (SNoL _b1)) (SNoLt (add_SNo (mul_SNo _b0 _b1) (mul_SNo _b8 _b10)) (add_SNo (mul_SNo _b8 _b1) (mul_SNo _b0 _b10)))))))) _b4))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => ((((((mul_SNo_prop_1 v1) v3) v2) v4) (SNo ((mul_SNo v1) v2))) (fun v5 : (SNo ((mul_SNo v1) v2)) => (fun v6 : (forall v7 : set, (((In v7) (SNoL v1)) -> (forall v8 : set, (((In v8) (SNoL v2)) -> ((SNoLt ((add_SNo ((mul_SNo v7) v2)) ((mul_SNo v1) v8))) ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo v7) v8))))))) => (fun v9 : (forall v10 : set, (((In v10) (SNoR v1)) -> (forall v11 : set, (((In v11) (SNoR v2)) -> ((SNoLt ((add_SNo ((mul_SNo v10) v2)) ((mul_SNo v1) v11))) ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo v10) v11))))))) => (fun v12 : (forall v13 : set, (((In v13) (SNoL v1)) -> (forall v14 : set, (((In v14) (SNoR v2)) -> ((SNoLt ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo v13) v14))) ((add_SNo ((mul_SNo v13) v2)) ((mul_SNo v1) v14))))))) => (fun v15 : (forall v16 : set, (((In v16) (SNoR v1)) -> (forall v17 : set, (((In v17) (SNoL v2)) -> ((SNoLt ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo v16) v17))) ((add_SNo ((mul_SNo v16) v2)) ((mul_SNo v1) v17))))))) => v5))))))))))
```

## SNo_mul_SNo_3 (#838)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x28196 : set, (forall x28197 : set, (forall x28198 : set, ((SNo x28196) -> ((SNo x28197) -> ((SNo x28198) -> (SNo ((mul_SNo x28196) ((mul_SNo x28197) x28198)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) (SNo_mul_SNo _b0 (mul_SNo _b1 _b2) (_b5 (SNo _b0) (λ (: _b6 set) (λ (: _b7 ((λ (: _b7 set) (meg_and (ordinal _b7) (SNo_ _b7 _b2))) _b6)) _b3))) (SNo_mul_SNo _b1 _b2 _b4 _b5))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => ((((SNo_mul_SNo v1) ((mul_SNo v2) v3)) ((v6 (SNo v1)) (fun v7 : set => (fun v8 : ((fun v9 : set => ((and (ordinal v9)) ((SNo_ v9) v3))) v7) => v4)))) ((((SNo_mul_SNo v2) v3) v5) v6))))))))
```

## mul_minus_SNo_distrR (#896)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x36467 : set, (forall x36468 : set, ((SNo x36467) -> ((SNo x36468) -> (((eq set) ((mul_SNo x36467) (minus_SNo x36468))) (minus_SNo ((mul_SNo x36467) x36468)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (mul_SNo_minus_distrR _b0 _b1 _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => ((((mul_SNo_minus_distrR v1) v2) v3) v4)))))
```

## int_SNo (#900)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x36575 : set, (((In x36575) int) -> (SNo x36575)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 int)) (int_SNo_cases SNo (λ (: _b2 set) (λ (: _b3 (In _b2 omega)) (nat_p_SNo _b2 (omega_nat_p _b2 _b3)))) (λ (: _b2 set) (λ (: _b3 (In _b2 omega)) (SNo_minus_SNo _b2 (omega_SNo _b2 _b3)))) _b0 _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) int) => (((((int_SNo_cases SNo) (fun v3 : set => (fun v4 : ((In v3) omega) => ((nat_p_SNo v3) ((omega_nat_p v3) v4))))) (fun v5 : set => (fun v6 : ((In v5) omega) => ((SNo_minus_SNo v5) ((omega_SNo v5) v6))))) v1) v2)))
```

## Subq_omega_int (#901)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((Subq omega) int)
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 omega)) (binunion_Subq_1 omega (Repl omega (λ (: _b2 set) (minus_SNo _b2))) _b0 _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) omega) => ((((binunion_Subq_1 omega) ((Repl omega) (fun v3 : set => (minus_SNo v3)))) v1) v2)))
```

## ordinal_ordsucc_pos (#911)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x36882 : set, ((ordinal x36882) -> ((SNoLt Empty) (ordsucc x36882))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (ordinal _b0)) (ordinal_In_SNoLt (ordsucc _b0) (ordinal_ordsucc _b0 _b1) meg_Empty (ordinal_0_In_ordsucc _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (ordinal v1) => ((((ordinal_In_SNoLt (ordsucc v1)) ((ordinal_ordsucc v1) v2)) Empty) ((ordinal_0_In_ordsucc v1) v2))))
```

## int_lin_comb_I (#928)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x37476 : set, (((In x37476) int) -> (forall x37477 : set, (((In x37477) int) -> (forall x37478 : set, (((In x37478) int) -> (((ex set) (fun x37479 : set => ((and ((In x37479) int)) ((ex set) (fun x37480 : set => ((and ((In x37480) int)) (((eq set) ((add_SNo ((mul_SNo x37479) x37476)) ((mul_SNo x37480) x37477))) x37478))))))) -> (((int_lin_comb x37476) x37477) x37478))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 int)) (λ (: _b2 set) (λ (: _b3 (In _b2 int)) (λ (: _b4 set) (λ (: _b5 (In _b4 int)) (λ (: _b6 (ex set (λ (: _b6 set) (meg_and (In _b6 int) (ex set (λ (: _b7 set) (meg_and (In _b7 int) (eq set (add_SNo (mul_SNo _b6 _b0) (mul_SNo _b7 _b2)) _b4)))))))) (and3I (meg_and (In _b0 int) (In _b2 int)) (In _b4 int) (ex set (λ (: _b7 set) (meg_and (In _b7 int) (ex set (λ (: _b8 set) (meg_and (In _b8 int) (eq set (add_SNo (mul_SNo _b7 _b0) (mul_SNo _b8 _b2)) _b4))))))) (andI (In _b0 int) (In _b2 int) _b1 _b3) (_b6 (In _b4 int) (λ (: _b7 set) (λ (: _b8 ((λ (: _b8 set) (meg_and (In _b8 int) (ex set (λ (: _b9 set) (meg_and (In _b9 int) (eq set (add_SNo (mul_SNo _b8 _b0) (mul_SNo _b9 _b2)) _b4)))))) _b7)) _b5))) _b6))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) int) => (fun v3 : set => (fun v4 : ((In v3) int) => (fun v5 : set => (fun v6 : ((In v5) int) => (fun v7 : ((ex set) (fun v8 : set => ((and ((In v8) int)) ((ex set) (fun v9 : set => ((and ((In v9) int)) (((eq set) ((add_SNo ((mul_SNo v8) v1)) ((mul_SNo v9) v3))) v5))))))) => ((((((and3I ((and ((In v1) int)) ((In v3) int))) ((In v5) int)) ((ex set) (fun v10 : set => ((and ((In v10) int)) ((ex set) (fun v11 : set => ((and ((In v11) int)) (((eq set) ((add_SNo ((mul_SNo v10) v1)) ((mul_SNo v11) v3))) v5)))))))) ((((andI ((In v1) int)) ((In v3) int)) v2) v4)) ((v7 ((In v5) int)) (fun v12 : set => (fun v13 : ((fun v14 : set => ((and ((In v14) int)) ((ex set) (fun v15 : set => ((and ((In v15) int)) (((eq set) ((add_SNo ((mul_SNo v14) v1)) ((mul_SNo v15) v3))) v5)))))) v12) => v6)))) v7))))))))
```

## int_lin_comb_E1 (#930)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x37530 : set, (forall x37531 : set, (forall x37532 : set, ((((int_lin_comb x37530) x37531) x37532) -> ((In x37530) int)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (int_lin_comb _b0 _b1 _b2)) (int_lin_comb_E _b0 _b1 _b2 _b3 (In _b0 int) (λ (: _b4 (In _b0 int)) (λ (: _b5 (In _b1 int)) (λ (: _b6 (In _b2 int)) (λ (: _b7 set) (λ (: _b8 (In _b7 int)) (λ (: _b9 set) (λ (: _b10 (In _b9 int)) (λ (: _b11 (eq set (add_SNo (mul_SNo _b7 _b0) (mul_SNo _b9 _b1)) _b2)) _b4)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (((int_lin_comb v1) v2) v3) => ((((((int_lin_comb_E v1) v2) v3) v4) ((In v1) int)) (fun v5 : ((In v1) int) => (fun v6 : ((In v2) int) => (fun v7 : ((In v3) int) => (fun v8 : set => (fun v9 : ((In v8) int) => (fun v10 : set => (fun v11 : ((In v10) int) => (fun v12 : (((eq set) ((add_SNo ((mul_SNo v8) v1)) ((mul_SNo v10) v2))) v3) => v5)))))))))))))
```

## int_lin_comb_E2 (#931)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x37545 : set, (forall x37546 : set, (forall x37547 : set, ((((int_lin_comb x37545) x37546) x37547) -> ((In x37546) int)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (int_lin_comb _b0 _b1 _b2)) (int_lin_comb_E _b0 _b1 _b2 _b3 (In _b1 int) (λ (: _b4 (In _b0 int)) (λ (: _b5 (In _b1 int)) (λ (: _b6 (In _b2 int)) (λ (: _b7 set) (λ (: _b8 (In _b7 int)) (λ (: _b9 set) (λ (: _b10 (In _b9 int)) (λ (: _b11 (eq set (add_SNo (mul_SNo _b7 _b0) (mul_SNo _b9 _b1)) _b2)) _b5)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (((int_lin_comb v1) v2) v3) => ((((((int_lin_comb_E v1) v2) v3) v4) ((In v2) int)) (fun v5 : ((In v1) int) => (fun v6 : ((In v2) int) => (fun v7 : ((In v3) int) => (fun v8 : set => (fun v9 : ((In v8) int) => (fun v10 : set => (fun v11 : ((In v10) int) => (fun v12 : (((eq set) ((add_SNo ((mul_SNo v8) v1)) ((mul_SNo v10) v2))) v3) => v6)))))))))))))
```

## int_lin_comb_E3 (#932)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x37560 : set, (forall x37561 : set, (forall x37562 : set, ((((int_lin_comb x37560) x37561) x37562) -> ((In x37562) int)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (int_lin_comb _b0 _b1 _b2)) (int_lin_comb_E _b0 _b1 _b2 _b3 (In _b2 int) (λ (: _b4 (In _b0 int)) (λ (: _b5 (In _b1 int)) (λ (: _b6 (In _b2 int)) (λ (: _b7 set) (λ (: _b8 (In _b7 int)) (λ (: _b9 set) (λ (: _b10 (In _b9 int)) (λ (: _b11 (eq set (add_SNo (mul_SNo _b7 _b0) (mul_SNo _b9 _b1)) _b2)) _b6)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (((int_lin_comb v1) v2) v3) => ((((((int_lin_comb_E v1) v2) v3) v4) ((In v3) int)) (fun v5 : ((In v1) int) => (fun v6 : ((In v2) int) => (fun v7 : ((In v3) int) => (fun v8 : set => (fun v9 : ((In v8) int) => (fun v10 : set => (fun v11 : ((In v10) int) => (fun v12 : (((eq set) ((add_SNo ((mul_SNo v8) v1)) ((mul_SNo v10) v2))) v3) => v7)))))))))))))
```

## int_lin_comb_E4 (#933)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x37575 : set, (forall x37576 : set, (forall x37577 : set, ((((int_lin_comb x37575) x37576) x37577) -> (forall x37578 : Prop, ((forall x37579 : set, (((In x37579) int) -> (forall x37580 : set, (((In x37580) int) -> ((((eq set) ((add_SNo ((mul_SNo x37579) x37575)) ((mul_SNo x37580) x37576))) x37577) -> x37578))))) -> x37578))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (int_lin_comb _b0 _b1 _b2)) (λ (: _b4 Prop) (λ (: _b5 (∀ (: _b5 set) (-> (In _b5 int) (∀ (: _b7 set) (-> (In _b7 int) (-> (eq set (add_SNo (mul_SNo _b5 _b0) (mul_SNo _b7 _b1)) _b2) _b4)))))) (int_lin_comb_E _b0 _b1 _b2 _b3 _b4 (λ (: _b6 (In _b0 int)) (λ (: _b7 (In _b1 int)) (λ (: _b8 (In _b2 int)) (λ (: _b9 set) (λ (: _b10 (In _b9 int)) (λ (: _b11 set) (λ (: _b12 (In _b11 int)) (λ (: _b13 (eq set (add_SNo (mul_SNo _b9 _b0) (mul_SNo _b11 _b1)) _b2)) (_b5 _b9 _b10 _b11 _b12 _b13))))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (((int_lin_comb v1) v2) v3) => (fun v5 : Prop => (fun v6 : (forall v7 : set, (((In v7) int) -> (forall v8 : set, (((In v8) int) -> ((((eq set) ((add_SNo ((mul_SNo v7) v1)) ((mul_SNo v8) v2))) v3) -> v5))))) => ((((((int_lin_comb_E v1) v2) v3) v4) v5) (fun v9 : ((In v1) int) => (fun v10 : ((In v2) int) => (fun v11 : ((In v3) int) => (fun v12 : set => (fun v13 : ((In v12) int) => (fun v14 : set => (fun v15 : ((In v14) int) => (fun v16 : (((eq set) ((add_SNo ((mul_SNo v12) v1)) ((mul_SNo v14) v2))) v3) => (((((v6 v12) v13) v14) v15) v16))))))))))))))))
```

## exp_SNo_nat_mul_add' (#976)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x39454 : set, ((SNo x39454) -> (forall x39455 : set, (((In x39455) omega) -> (forall x39456 : set, (((In x39456) omega) -> (((eq set) ((mul_SNo ((exp_SNo_nat x39454) x39455)) ((exp_SNo_nat x39454) x39456))) ((exp_SNo_nat x39454) ((add_SNo x39455) x39456)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 set) (λ (: _b3 (In _b2 omega)) (λ (: _b4 set) (λ (: _b5 (In _b4 omega)) (exp_SNo_nat_mul_add _b0 _b1 _b2 (omega_nat_p _b2 _b3) _b4 (omega_nat_p _b4 _b5))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : set => (fun v4 : ((In v3) omega) => (fun v5 : set => (fun v6 : ((In v5) omega) => ((((((exp_SNo_nat_mul_add v1) v2) v3) ((omega_nat_p v3) v4)) v5) ((omega_nat_p v5) v6))))))))
```

## omega_diadic_rational_p (#998)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x40809 : set, (((In x40809) omega) -> (diadic_rational_p x40809)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 omega)) (int_diadic_rational_p _b0 (Subq_omega_int _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) omega) => ((int_diadic_rational_p v1) ((Subq_omega_int v1) v2))))
```

## SNo_recip_SNo_pos (#1025)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x42877 : set, ((SNo x42877) -> (((SNoLt Empty) x42877) -> (SNo (recip_SNo_pos x42877)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 (SNoLt meg_Empty _b0)) (andEL (SNo (recip_SNo_pos _b0)) (eq set (mul_SNo _b0 (recip_SNo_pos _b0)) (ordsucc meg_Empty)) (recip_SNo_pos_prop1 _b0 _b1 _b2)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : ((SNoLt Empty) v1) => (((andEL (SNo (recip_SNo_pos v1))) (((eq set) ((mul_SNo v1) (recip_SNo_pos v1))) (ordsucc Empty))) (((recip_SNo_pos_prop1 v1) v2) v3)))))
```

## recip_SNo_pos_invR (#1026)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x42883 : set, ((SNo x42883) -> (((SNoLt Empty) x42883) -> (((eq set) ((mul_SNo x42883) (recip_SNo_pos x42883))) (ordsucc Empty)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 (SNoLt meg_Empty _b0)) (andER (SNo (recip_SNo_pos _b0)) (eq set (mul_SNo _b0 (recip_SNo_pos _b0)) (ordsucc meg_Empty)) (recip_SNo_pos_prop1 _b0 _b1 _b2)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : ((SNoLt Empty) v1) => (((andER (SNo (recip_SNo_pos v1))) (((eq set) ((mul_SNo v1) (recip_SNo_pos v1))) (ordsucc Empty))) (((recip_SNo_pos_prop1 v1) v2) v3)))))
```

## mul_SNo_nonzero_cancel_L (#1039)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x42990 : set, (forall x42991 : set, (forall x42992 : set, ((SNo x42990) -> ((((neq set) x42990) Empty) -> ((SNo x42991) -> ((SNo x42992) -> ((((eq set) ((mul_SNo x42990) x42991)) ((mul_SNo x42990) x42992)) -> (((eq set) x42991) x42992)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (neq set _b0 meg_Empty)) (λ (: _b5 (SNo _b1)) (λ (: _b6 (SNo _b2)) (λ (: _b7 (eq set (mul_SNo _b0 _b1) (mul_SNo _b0 _b2))) (mul_SNo_nonzero_cancel _b0 _b1 _b2 _b3 _b4 _b5 _b6 _b7)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (((neq set) v1) Empty) => (fun v6 : (SNo v2) => (fun v7 : (SNo v3) => (fun v8 : (((eq set) ((mul_SNo v1) v2)) ((mul_SNo v1) v3)) => ((((((((mul_SNo_nonzero_cancel v1) v2) v3) v4) v5) v6) v7) v8)))))))))
```

## recip_SNo_pos_pos (#1053)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x43208 : set, ((SNo x43208) -> (((SNoLt Empty) x43208) -> ((SNoLt Empty) (recip_SNo_pos x43208)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 (SNoLt meg_Empty _b0)) (recip_SNo_pos_is_pos _b0 _b1 _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : ((SNoLt Empty) v1) => (((recip_SNo_pos_is_pos v1) v2) v3))))
```

## real_SNo (#1068)

Found by: hints+cases, fuel 3000. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x43619 : set, (((In x43619) real) -> (SNo x43619)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 real)) (real_E _b0 _b1 (SNo _b0) (λ (: _b2 (SNo _b0)) (λ (: _b3 (In (SNoLev _b0) (ordsucc omega))) (λ (: _b4 (In _b0 (SNoS_ (ordsucc omega)))) (λ (: _b5 (SNoLt (minus_SNo omega) _b0)) (λ (: _b6 (SNoLt _b0 omega)) (λ (: _b7 (∀ (: _b7 set) (-> (In _b7 (SNoS_ omega)) (-> (∀ (: _b9 set) (-> (In _b9 omega) (SNoLt (abs_SNo (add_SNo _b7 (minus_SNo _b0))) (eps_ _b9)))) (eq set _b7 _b0))))) (λ (: _b8 (∀ (: _b8 set) (-> (In _b8 omega) (ex set (λ (: _b10 set) (meg_and (In _b10 (SNoS_ omega)) (meg_and (SNoLt _b10 _b0) (SNoLt _b0 (add_SNo _b10 (eps_ _b8)))))))))) _b2))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) real) => ((((real_E v1) v2) (SNo v1)) (fun v3 : (SNo v1) => (fun v4 : ((In (SNoLev v1)) (ordsucc omega)) => (fun v5 : ((In v1) (SNoS_ (ordsucc omega))) => (fun v6 : ((SNoLt (minus_SNo omega)) v1) => (fun v7 : ((SNoLt v1) omega) => (fun v8 : (forall v9 : set, (((In v9) (SNoS_ omega)) -> ((forall v10 : set, (((In v10) omega) -> ((SNoLt (abs_SNo ((add_SNo v9) (minus_SNo v1)))) (eps_ v10)))) -> (((eq set) v9) v1)))) => (fun v11 : (forall v12 : set, (((In v12) omega) -> ((ex set) (fun v13 : set => ((and ((In v13) (SNoS_ omega))) ((and ((SNoLt v13) v1)) ((SNoLt v1) ((add_SNo v13) (eps_ v12))))))))) => v3))))))))))
```

## SNo_sqrt_SNo_SNoCutP (#1143)

Found by: no hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x63682 : set, ((SNo x63682) -> (((SNoLe Empty) x63682) -> ((SNoCutP ((famunion omega) (fun x63683 : set => ((ap (((SNo_sqrtaux x63682) sqrt_SNo_nonneg) x63683)) Empty)))) ((famunion omega) (fun x63684 : set => ((ap (((SNo_sqrtaux x63682) sqrt_SNo_nonneg) x63684)) (ordsucc Empty))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 (SNoLe meg_Empty _b0)) (sqrt_SNo_nonneg_prop1b _b0 (_b2 (SNo _b0) (λ (: _b3 (PNoLt (SNoLev meg_Empty) (λ (: _b3 set) (In _b3 meg_Empty)) (SNoLev _b0) (λ (: _b3 set) (In _b3 _b0)))) _b1) (λ (: _b3 (meg_and (eq set (SNoLev meg_Empty) (SNoLev _b0)) (PNoEq_ (SNoLev meg_Empty) (λ (: _b3 set) (In _b3 meg_Empty)) (λ (: _b3 set) (In _b3 _b0))))) _b1)) _b2 (λ (: _b3 set) (λ (: _b4 (nat_p _b3)) (SNo_sqrtaux_0_1_prop _b0 _b1 _b2 _b3 _b4)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : ((SNoLe Empty) v1) => ((((sqrt_SNo_nonneg_prop1b v1) (((v3 (SNo v1)) (fun v4 : ((((PNoLt (SNoLev Empty)) (fun v5 : set => ((In v5) Empty))) (SNoLev v1)) (fun v6 : set => ((In v6) v1))) => v2)) (fun v7 : ((and (((eq set) (SNoLev Empty)) (SNoLev v1))) (((PNoEq_ (SNoLev Empty)) (fun v8 : set => ((In v8) Empty))) (fun v9 : set => ((In v9) v1)))) => v2))) v3) (fun v10 : set => (fun v11 : (nat_p v10) => (((((SNo_sqrtaux_0_1_prop v1) v2) v3) v10) v11)))))))
```

## SNo_sqrt_SNo_nonneg (#1144)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x63688 : set, ((SNo x63688) -> (((SNoLe Empty) x63688) -> (SNo (sqrt_SNo_nonneg x63688)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 (SNoLe meg_Empty _b0)) (andEL (SNo (sqrt_SNo_nonneg _b0)) (SNoLe meg_Empty (sqrt_SNo_nonneg _b0)) (andEL (meg_and (SNo (sqrt_SNo_nonneg _b0)) (SNoLe meg_Empty (sqrt_SNo_nonneg _b0))) (eq set (mul_SNo (sqrt_SNo_nonneg _b0) (sqrt_SNo_nonneg _b0)) _b0) (sqrt_SNo_nonneg_prop1 _b0 _b1 _b2))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : ((SNoLe Empty) v1) => (((andEL (SNo (sqrt_SNo_nonneg v1))) ((SNoLe Empty) (sqrt_SNo_nonneg v1))) (((andEL ((and (SNo (sqrt_SNo_nonneg v1))) ((SNoLe Empty) (sqrt_SNo_nonneg v1)))) (((eq set) ((mul_SNo (sqrt_SNo_nonneg v1)) (sqrt_SNo_nonneg v1))) v1)) (((sqrt_SNo_nonneg_prop1 v1) v2) v3))))))
```

## sqrt_SNo_nonneg_nonneg (#1145)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x63696 : set, ((SNo x63696) -> (((SNoLe Empty) x63696) -> ((SNoLe Empty) (sqrt_SNo_nonneg x63696)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 (SNoLe meg_Empty _b0)) (andER (SNo (sqrt_SNo_nonneg _b0)) (SNoLe meg_Empty (sqrt_SNo_nonneg _b0)) (andEL (meg_and (SNo (sqrt_SNo_nonneg _b0)) (SNoLe meg_Empty (sqrt_SNo_nonneg _b0))) (eq set (mul_SNo (sqrt_SNo_nonneg _b0) (sqrt_SNo_nonneg _b0)) _b0) (sqrt_SNo_nonneg_prop1 _b0 _b1 _b2))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : ((SNoLe Empty) v1) => (((andER (SNo (sqrt_SNo_nonneg v1))) ((SNoLe Empty) (sqrt_SNo_nonneg v1))) (((andEL ((and (SNo (sqrt_SNo_nonneg v1))) ((SNoLe Empty) (sqrt_SNo_nonneg v1)))) (((eq set) ((mul_SNo (sqrt_SNo_nonneg v1)) (sqrt_SNo_nonneg v1))) v1)) (((sqrt_SNo_nonneg_prop1 v1) v2) v3))))))
```

## sqrt_SNo_nonneg_sqr (#1146)

Found by: hints. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x63704 : set, ((SNo x63704) -> (((SNoLe Empty) x63704) -> (((eq set) ((mul_SNo (sqrt_SNo_nonneg x63704)) (sqrt_SNo_nonneg x63704))) x63704))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 (SNoLe meg_Empty _b0)) (andER (meg_and (SNo (sqrt_SNo_nonneg _b0)) (SNoLe meg_Empty (sqrt_SNo_nonneg _b0))) (eq set (mul_SNo (sqrt_SNo_nonneg _b0) (sqrt_SNo_nonneg _b0)) _b0) (sqrt_SNo_nonneg_prop1 _b0 _b1 _b2)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => (fun v3 : ((SNoLe Empty) v1) => (((andER ((and (SNo (sqrt_SNo_nonneg v1))) ((SNoLe Empty) (sqrt_SNo_nonneg v1)))) (((eq set) ((mul_SNo (sqrt_SNo_nonneg v1)) (sqrt_SNo_nonneg v1))) v1)) (((sqrt_SNo_nonneg_prop1 v1) v2) v3)))))
```

## Inj0_inj (#410)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11054 : set, (forall x11055 : set, ((((eq set) (Inj0 x11054)) (Inj0 x11055)) -> (((eq set) x11054) x11055))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (eq set (Inj0 _b0) (Inj0 _b1))) (Unj_Inj0_eq _b0 (λ (: _b3 set) (λ (: _b4 set) (eq set _b3 _b1))) (Unj_Inj0_eq _b1 (λ (: _b3 set) (λ (: _b4 set) (eq set (Unj (Inj0 _b0)) _b3))) (_b2 (λ (: _b3 set) (λ (: _b4 set) (eq set (Unj _b4) (Unj (Inj0 _b1))))) (λ (: _b3 (-> set (-> set Prop))) (λ (: _b4 (_b3 (Unj (Inj0 _b1)) (Unj (Inj0 _b1)))) _b4))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (((eq set) (Inj0 v1)) (Inj0 v2)) => (((Unj_Inj0_eq v1) (fun v4 : set => (fun v5 : set => (((eq set) v4) v2)))) (((Unj_Inj0_eq v2) (fun v6 : set => (fun v7 : set => (((eq set) (Unj (Inj0 v1))) v6)))) ((v3 (fun v8 : set => (fun v9 : set => (((eq set) (Unj v9)) (Unj (Inj0 v2)))))) (fun v10 : (set -> (set -> Prop)) => (fun v11 : ((v10 (Unj (Inj0 v2))) (Unj (Inj0 v2))) => v11))))))))
```

## SNo_extend1_SNo (#667)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x18359 : set, ((SNo x18359) -> (SNo (SNo_extend1 x18359))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (SNo_SNo (ordsucc (SNoLev _b0)) (ordinal_ordsucc (SNoLev _b0) (SNoLev_ordinal _b0 _b1)) (SNo_extend1 _b0) (SNo_extend1_SNo_ _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => ((((SNo_SNo (ordsucc (SNoLev v1))) ((ordinal_ordsucc (SNoLev v1)) ((SNoLev_ordinal v1) v2))) (SNo_extend1 v1)) ((SNo_extend1_SNo_ v1) v2))))
```

## SNo_extend1_SNoLev (#669)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x18365 : set, ((SNo x18365) -> (((eq set) (SNoLev (SNo_extend1 x18365))) (ordsucc (SNoLev x18365)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) (SNoLev_uniq2 (ordsucc (SNoLev _b0)) (ordinal_ordsucc (SNoLev _b0) (SNoLev_ordinal _b0 _b1)) (SNo_extend1 _b0) (SNo_extend1_SNo_ _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => ((((SNoLev_uniq2 (ordsucc (SNoLev v1))) ((ordinal_ordsucc (SNoLev v1)) ((SNoLev_ordinal v1) v2))) (SNo_extend1 v1)) ((SNo_extend1_SNo_ v1) v2))))
```

## SNo_extend1_restr_eq (#715)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x20797 : set, ((SNo x20797) -> (((eq set) x20797) ((binintersect (SNo_extend1 x20797)) (SNoElts_ (SNoLev x20797))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (SNo _b0)) ((λ (: _b2 (SNo (SNo_extend1 _b0))) ((λ (: _b3 (In (SNoLev _b0) (SNoLev (SNo_extend1 _b0)))) (SNo_eq _b0 (binintersect (SNo_extend1 _b0) (SNoElts_ (SNoLev _b0))) _b1 (restr_SNo (SNo_extend1 _b0) _b2 (SNoLev _b0) _b3) (λ (: _b4 (-> set (-> set Prop))) (restr_SNoLev (SNo_extend1 _b0) _b2 (SNoLev _b0) _b3 (λ (: _b5 set) (λ (: _b6 set) (_b4 _b6 _b5))))) (SNoEq_sym_ (SNoLev _b0) (binintersect (SNo_extend1 _b0) (SNoElts_ (SNoLev _b0))) _b0 (SNoEq_tra_ (SNoLev _b0) (binintersect (SNo_extend1 _b0) (SNoElts_ (SNoLev _b0))) (SNo_extend1 _b0) _b0 (restr_SNoEq (SNo_extend1 _b0) _b2 (SNoLev _b0) _b3) (SNo_extend1_SNoEq _b0 _b1))))) (SNo_extend1_SNoLev _b0 _b1 (λ (: _b3 set) (λ (: _b4 set) (In (SNoLev _b0) _b4))) (ordsuccI2 (SNoLev _b0))))) (SNo_extend1_SNo _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (SNo v1) => ((fun v3 : (SNo (SNo_extend1 v1)) => ((fun v4 : ((In (SNoLev v1)) (SNoLev (SNo_extend1 v1))) => ((((((SNo_eq v1) ((binintersect (SNo_extend1 v1)) (SNoElts_ (SNoLev v1)))) v2) ((((restr_SNo (SNo_extend1 v1)) v3) (SNoLev v1)) v4)) (fun v5 : (set -> (set -> Prop)) => (((((restr_SNoLev (SNo_extend1 v1)) v3) (SNoLev v1)) v4) (fun v6 : set => (fun v7 : set => ((v5 v7) v6)))))) ((((SNoEq_sym_ (SNoLev v1)) ((binintersect (SNo_extend1 v1)) (SNoElts_ (SNoLev v1)))) v1) ((((((SNoEq_tra_ (SNoLev v1)) ((binintersect (SNo_extend1 v1)) (SNoElts_ (SNoLev v1)))) (SNo_extend1 v1)) v1) ((((restr_SNoEq (SNo_extend1 v1)) v3) (SNoLev v1)) v4)) ((SNo_extend1_SNoEq v1) v2))))) ((((SNo_extend1_SNoLev v1) v2) (fun v8 : set => (fun v9 : set => ((In (SNoLev v1)) v9)))) (ordsuccI2 (SNoLev v1))))) ((SNo_extend1_SNo v1) v2))))
```

## mul_SNo_rotate_3_1 (#861)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33250 : set, (forall x33251 : set, (forall x33252 : set, ((SNo x33250) -> ((SNo x33251) -> ((SNo x33252) -> (((eq set) ((mul_SNo x33250) ((mul_SNo x33251) x33252))) ((mul_SNo x33252) ((mul_SNo x33250) x33251)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) ((λ (: _b6 set) (λ (: _b7 set) (λ (: _b8 (∀ (: _b8 (-> set Prop)) (-> (_b8 _b7) (_b8 _b6)))) (λ (: _b9 (-> set (-> set Prop))) (_b8 (λ (: _b10 set) (-> (_b9 _b10 _b7) (_b9 _b7 _b10))) (λ (: _b10 (_b9 _b7 _b7)) _b10)))))) (mul_SNo _b0 (mul_SNo _b1 _b2)) (mul_SNo _b2 (mul_SNo _b0 _b1)) (λ (: _b6 (-> set Prop)) (λ (: _b7 (_b6 (mul_SNo _b2 (mul_SNo _b0 _b1)))) ((λ (: _b8 set) (λ (: _b9 set) (λ (: _b10 (∀ (: _b10 (-> set Prop)) (-> (_b10 _b9) (_b10 _b8)))) (λ (: _b11 (-> set (-> set Prop))) (_b10 (λ (: _b12 set) (-> (_b11 _b12 _b9) (_b11 _b9 _b12))) (λ (: _b12 (_b11 _b9 _b9)) _b12)))))) (mul_SNo _b0 (mul_SNo _b1 _b2)) (mul_SNo _b0 (mul_SNo _b2 _b1)) (λ (: _b8 (-> set Prop)) (λ (: _b9 (_b8 (mul_SNo _b0 (mul_SNo _b2 _b1)))) ((λ (: _b10 (-> set (-> set Prop))) (mul_SNo_com _b1 _b2 _b4 _b5 (λ (: _b11 set) (λ (: _b12 set) (_b10 (mul_SNo _b0 _b11) (mul_SNo _b0 _b12)))))) (λ (: _b10 set) _b8) _b9))) (λ (: _b8 set) _b6) (mul_SNo_assoc _b0 _b2 _b1 _b3 _b5 _b4 (λ (: _b8 set) _b6) ((λ (: _b8 set) (λ (: _b9 set) (λ (: _b10 (∀ (: _b10 (-> set Prop)) (-> (_b10 _b9) (_b10 _b8)))) (λ (: _b11 (-> set (-> set Prop))) (_b10 (λ (: _b12 set) (-> (_b11 _b12 _b9) (_b11 _b9 _b12))) (λ (: _b12 (_b11 _b9 _b9)) _b12)))))) (mul_SNo (mul_SNo _b0 _b2) _b1) (mul_SNo (mul_SNo _b2 _b0) _b1) (λ (: _b8 (-> set Prop)) (λ (: _b9 (_b8 (mul_SNo (mul_SNo _b2 _b0) _b1))) ((λ (: _b10 (-> set (-> set Prop))) (mul_SNo_com _b0 _b2 _b3 _b5 (λ (: _b11 set) (λ (: _b12 set) (_b10 (mul_SNo _b11 _b1) (mul_SNo _b12 _b1)))))) (λ (: _b10 set) _b8) _b9))) (λ (: _b8 set) _b6) ((λ (: _b8 (-> set (-> set Prop))) (mul_SNo_assoc _b2 _b0 _b1 _b5 _b3 _b4 (λ (: _b9 set) (λ (: _b10 set) (_b8 _b10 _b9))))) (λ (: _b8 set) _b6) _b7)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => ((((fun v7 : set => (fun v8 : set => (fun v9 : (forall v10 : (set -> Prop), ((v10 v8) -> (v10 v7))) => (fun v11 : (set -> (set -> Prop)) => ((v9 (fun v12 : set => (((v11 v12) v8) -> ((v11 v8) v12)))) (fun v13 : ((v11 v8) v8) => v13)))))) ((mul_SNo v1) ((mul_SNo v2) v3))) ((mul_SNo v3) ((mul_SNo v1) v2))) (fun v14 : (set -> Prop) => (fun v15 : (v14 ((mul_SNo v3) ((mul_SNo v1) v2))) => ((((((fun v16 : set => (fun v17 : set => (fun v18 : (forall v19 : (set -> Prop), ((v19 v17) -> (v19 v16))) => (fun v20 : (set -> (set -> Prop)) => ((v18 (fun v21 : set => (((v20 v21) v17) -> ((v20 v17) v21)))) (fun v22 : ((v20 v17) v17) => v22)))))) ((mul_SNo v1) ((mul_SNo v2) v3))) ((mul_SNo v1) ((mul_SNo v3) v2))) (fun v23 : (set -> Prop) => (fun v24 : (v23 ((mul_SNo v1) ((mul_SNo v3) v2))) => (((fun v25 : (set -> (set -> Prop)) => (((((mul_SNo_com v2) v3) v5) v6) (fun v26 : set => (fun v27 : set => ((v25 ((mul_SNo v1) v26)) ((mul_SNo v1) v27)))))) (fun v28 : set => v23)) v24)))) (fun v29 : set => v14)) ((((((((mul_SNo_assoc v1) v3) v2) v4) v6) v5) (fun v30 : set => v14)) ((((((fun v31 : set => (fun v32 : set => (fun v33 : (forall v34 : (set -> Prop), ((v34 v32) -> (v34 v31))) => (fun v35 : (set -> (set -> Prop)) => ((v33 (fun v36 : set => (((v35 v36) v32) -> ((v35 v32) v36)))) (fun v37 : ((v35 v32) v32) => v37)))))) ((mul_SNo ((mul_SNo v1) v3)) v2)) ((mul_SNo ((mul_SNo v3) v1)) v2)) (fun v38 : (set -> Prop) => (fun v39 : (v38 ((mul_SNo ((mul_SNo v3) v1)) v2)) => (((fun v40 : (set -> (set -> Prop)) => (((((mul_SNo_com v1) v3) v4) v6) (fun v41 : set => (fun v42 : set => ((v40 ((mul_SNo v41) v2)) ((mul_SNo v42) v2)))))) (fun v43 : set => v38)) v39)))) (fun v44 : set => v14)) (((fun v45 : (set -> (set -> Prop)) => (((((((mul_SNo_assoc v3) v1) v2) v6) v4) v5) (fun v46 : set => (fun v47 : set => ((v45 v47) v46))))) (fun v48 : set => v14)) v15)))))))))))))
```

## mul_SNo_com_3_0_1 (#884)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33854 : set, (forall x33855 : set, (forall x33856 : set, ((SNo x33854) -> ((SNo x33855) -> ((SNo x33856) -> (((eq set) ((mul_SNo x33854) ((mul_SNo x33855) x33856))) ((mul_SNo x33855) ((mul_SNo x33854) x33856)))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) (mul_SNo_assoc _b0 _b1 _b2 _b3 _b4 _b5 (λ (: _b6 set) (λ (: _b7 set) (eq set _b7 (mul_SNo _b1 (mul_SNo _b0 _b2))))) (mul_SNo_assoc _b1 _b0 _b2 _b4 _b3 _b5 (λ (: _b6 set) (λ (: _b7 set) (eq set (mul_SNo (mul_SNo _b0 _b1) _b2) _b7))) ((λ (: _b6 set) (λ (: _b7 set) (λ (: _b8 (∀ (: _b8 (-> set Prop)) (-> (_b8 _b7) (_b8 _b6)))) (λ (: _b9 (-> set (-> set Prop))) (_b8 (λ (: _b10 set) (-> (_b9 _b10 _b7) (_b9 _b7 _b10))) (λ (: _b10 (_b9 _b7 _b7)) _b10)))))) (mul_SNo (mul_SNo _b0 _b1) _b2) (mul_SNo (mul_SNo _b1 _b0) _b2) (λ (: _b6 (-> set Prop)) (λ (: _b7 (_b6 (mul_SNo (mul_SNo _b1 _b0) _b2))) ((λ (: _b8 (-> set (-> set Prop))) (mul_SNo_com _b0 _b1 _b3 _b4 (λ (: _b9 set) (λ (: _b10 set) (_b8 (mul_SNo _b9 _b2) (mul_SNo _b10 _b2)))))) (λ (: _b8 set) _b6) _b7))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => ((((((((mul_SNo_assoc v1) v2) v3) v4) v5) v6) (fun v7 : set => (fun v8 : set => (((eq set) v8) ((mul_SNo v2) ((mul_SNo v1) v3)))))) ((((((((mul_SNo_assoc v2) v1) v3) v5) v4) v6) (fun v9 : set => (fun v10 : set => (((eq set) ((mul_SNo ((mul_SNo v1) v2)) v3)) v10)))) ((((fun v11 : set => (fun v12 : set => (fun v13 : (forall v14 : (set -> Prop), ((v14 v12) -> (v14 v11))) => (fun v15 : (set -> (set -> Prop)) => ((v13 (fun v16 : set => (((v15 v16) v12) -> ((v15 v12) v16)))) (fun v17 : ((v15 v12) v12) => v17)))))) ((mul_SNo ((mul_SNo v1) v2)) v3)) ((mul_SNo ((mul_SNo v2) v1)) v3)) (fun v18 : (set -> Prop) => (fun v19 : (v18 ((mul_SNo ((mul_SNo v2) v1)) v3)) => (((fun v20 : (set -> (set -> Prop)) => (((((mul_SNo_com v1) v2) v4) v5) (fun v21 : set => (fun v22 : set => ((v20 ((mul_SNo v21) v3)) ((mul_SNo v22) v3)))))) (fun v23 : set => v18)) v19))))))))))))
```

## mul_SNo_com_3b_1_2 (#885)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33880 : set, (forall x33881 : set, (forall x33882 : set, ((SNo x33880) -> ((SNo x33881) -> ((SNo x33882) -> (((eq set) ((mul_SNo ((mul_SNo x33880) x33881)) x33882)) ((mul_SNo ((mul_SNo x33880) x33882)) x33881))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) (mul_SNo_assoc _b0 _b1 _b2 _b3 _b4 _b5 (λ (: _b6 set) (λ (: _b7 set) (eq set _b6 (mul_SNo (mul_SNo _b0 _b2) _b1)))) (mul_SNo_assoc _b0 _b2 _b1 _b3 _b5 _b4 (λ (: _b6 set) (λ (: _b7 set) (eq set (mul_SNo _b0 (mul_SNo _b1 _b2)) _b6))) ((λ (: _b6 set) (λ (: _b7 set) (λ (: _b8 (∀ (: _b8 (-> set Prop)) (-> (_b8 _b7) (_b8 _b6)))) (λ (: _b9 (-> set (-> set Prop))) (_b8 (λ (: _b10 set) (-> (_b9 _b10 _b7) (_b9 _b7 _b10))) (λ (: _b10 (_b9 _b7 _b7)) _b10)))))) (mul_SNo _b0 (mul_SNo _b1 _b2)) (mul_SNo _b0 (mul_SNo _b2 _b1)) (λ (: _b6 (-> set Prop)) (λ (: _b7 (_b6 (mul_SNo _b0 (mul_SNo _b2 _b1)))) ((λ (: _b8 (-> set (-> set Prop))) (mul_SNo_com _b1 _b2 _b4 _b5 (λ (: _b9 set) (λ (: _b10 set) (_b8 (mul_SNo _b0 _b9) (mul_SNo _b0 _b10)))))) (λ (: _b8 set) _b6) _b7))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => ((((((((mul_SNo_assoc v1) v2) v3) v4) v5) v6) (fun v7 : set => (fun v8 : set => (((eq set) v7) ((mul_SNo ((mul_SNo v1) v3)) v2))))) ((((((((mul_SNo_assoc v1) v3) v2) v4) v6) v5) (fun v9 : set => (fun v10 : set => (((eq set) ((mul_SNo v1) ((mul_SNo v2) v3))) v9)))) ((((fun v11 : set => (fun v12 : set => (fun v13 : (forall v14 : (set -> Prop), ((v14 v12) -> (v14 v11))) => (fun v15 : (set -> (set -> Prop)) => ((v13 (fun v16 : set => (((v15 v16) v12) -> ((v15 v12) v16)))) (fun v17 : ((v15 v12) v12) => v17)))))) ((mul_SNo v1) ((mul_SNo v2) v3))) ((mul_SNo v1) ((mul_SNo v3) v2))) (fun v18 : (set -> Prop) => (fun v19 : (v18 ((mul_SNo v1) ((mul_SNo v3) v2))) => (((fun v20 : (set -> (set -> Prop)) => (((((mul_SNo_com v2) v3) v5) v6) (fun v21 : set => (fun v22 : set => ((v20 ((mul_SNo v1) v21)) ((mul_SNo v1) v22)))))) (fun v23 : set => v18)) v19))))))))))))
```

## mul_SNo_com_4_inner_mid (#886)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33906 : set, (forall x33907 : set, (forall x33908 : set, (forall x33909 : set, ((SNo x33906) -> ((SNo x33907) -> ((SNo x33908) -> ((SNo x33909) -> (((eq set) ((mul_SNo ((mul_SNo x33906) x33907)) ((mul_SNo x33908) x33909))) ((mul_SNo ((mul_SNo x33906) x33908)) ((mul_SNo x33907) x33909)))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 (SNo _b0)) (λ (: _b5 (SNo _b1)) (λ (: _b6 (SNo _b2)) (λ (: _b7 (SNo _b3)) (mul_SNo_assoc (mul_SNo _b0 _b1) _b2 _b3 (SNo_mul_SNo _b0 _b1 _b4 _b5) _b6 _b7 (λ (: _b8 set) (λ (: _b9 set) (eq set _b9 (mul_SNo (mul_SNo _b0 _b2) (mul_SNo _b1 _b3))))) (mul_SNo_com_3b_1_2 _b0 _b1 _b2 _b4 _b5 _b6 (λ (: _b8 set) (λ (: _b9 set) (eq set (mul_SNo _b9 _b3) (mul_SNo (mul_SNo _b0 _b2) (mul_SNo _b1 _b3))))) (λ (: _b8 (-> set (-> set Prop))) (mul_SNo_assoc (mul_SNo _b0 _b2) _b1 _b3 (SNo_mul_SNo _b0 _b2 _b4 _b6) _b5 _b7 (λ (: _b9 set) (λ (: _b10 set) (_b8 _b10 _b9)))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : set => (fun v5 : (SNo v1) => (fun v6 : (SNo v2) => (fun v7 : (SNo v3) => (fun v8 : (SNo v4) => ((((((((mul_SNo_assoc ((mul_SNo v1) v2)) v3) v4) ((((SNo_mul_SNo v1) v2) v5) v6)) v7) v8) (fun v9 : set => (fun v10 : set => (((eq set) v10) ((mul_SNo ((mul_SNo v1) v3)) ((mul_SNo v2) v4)))))) ((((((((mul_SNo_com_3b_1_2 v1) v2) v3) v5) v6) v7) (fun v11 : set => (fun v12 : set => (((eq set) ((mul_SNo v12) v4)) ((mul_SNo ((mul_SNo v1) v3)) ((mul_SNo v2) v4)))))) (fun v13 : (set -> (set -> Prop)) => (((((((mul_SNo_assoc ((mul_SNo v1) v3)) v2) v4) ((((SNo_mul_SNo v1) v3) v5) v7)) v6) v8) (fun v14 : set => (fun v15 : set => ((v13 v15) v14)))))))))))))))
```

## Pi_SNo_S (#949)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x38328 : (set -> set), (forall x38329 : set, ((nat_p x38329) -> (((eq set) ((Pi_SNo x38328) (ordsucc x38329))) ((mul_SNo ((Pi_SNo x38328) x38329)) (x38328 x38329))))))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set set)) (λ (: _b1 set) (λ (: _b2 (nat_p _b1)) (nat_primrec_S (ordsucc meg_Empty) (λ (: _b3 set) (λ (: _b4 set) (mul_SNo _b4 (_b0 _b3)))) _b1 _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> set) => (fun v2 : set => (fun v3 : (nat_p v2) => ((((nat_primrec_S (ordsucc Empty)) (fun v4 : set => (fun v5 : set => ((mul_SNo v5) (v1 v4))))) v2) v3))))
```

## sqrt_SNo_nonneg_eq (#1133)

Found by: transfer.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x60474 : set, ((SNo x60474) -> (((eq set) (sqrt_SNo_nonneg x60474)) (((fun x60475 : set => (fun x60476 : (set -> set) => ((SNoCut ((famunion omega) (fun x60477 : set => ((ap (((SNo_sqrtaux x60475) x60476) x60477)) Empty)))) ((famunion omega) (fun x60478 : set => ((ap (((SNo_sqrtaux x60475) x60476) x60478)) (ordsucc Empty))))))) x60474) sqrt_SNo_nonneg))))
```
Proof (MeTTa):
```
(SNo_rec_i_eq (λ (: _b0 set) (λ (: _b1 (-> set set)) (SNoCut (famunion omega (λ (: _b2 set) (ap (SNo_sqrtaux _b0 _b1 _b2) meg_Empty))) (famunion omega (λ (: _b2 set) (ap (SNo_sqrtaux _b0 _b1 _b2) (ordsucc meg_Empty))))))) (λ (: _b0 set) (λ (: _b1 (SNo _b0)) (λ (: _b2 (-> set set)) (λ (: _b3 (-> set set)) (λ (: _b4 (∀ (: _b4 set) (-> (In _b4 (SNoS_ (SNoLev _b0))) (eq set (_b2 _b4) (_b3 _b4))))) ((λ (: _b5 set) (λ (: _b6 set) (λ (: _b7 (∀ (: _b7 (-> set Prop)) (-> (_b7 _b6) (_b7 _b5)))) (λ (: _b8 (-> set (-> set Prop))) (_b7 (λ (: _b9 set) (-> (_b8 _b9 _b6) (_b8 _b6 _b9))) (λ (: _b9 (_b8 _b6 _b6)) _b9)))))) (SNoCut (famunion omega (λ (: _b5 set) (ap (SNo_sqrtaux _b0 _b2 _b5) meg_Empty))) (famunion omega (λ (: _b5 set) (ap (SNo_sqrtaux _b0 _b2 _b5) (ordsucc meg_Empty))))) (SNoCut (famunion omega (λ (: _b5 set) (ap (SNo_sqrtaux _b0 _b3 _b5) meg_Empty))) (famunion omega (λ (: _b5 set) (ap (SNo_sqrtaux _b0 _b3 _b5) (ordsucc meg_Empty))))) (λ (: _b5 (-> set Prop)) (λ (: _b6 (_b5 (SNoCut (famunion omega (λ (: _b6 set) (ap (SNo_sqrtaux _b0 _b3 _b6) meg_Empty))) (famunion omega (λ (: _b6 set) (ap (SNo_sqrtaux _b0 _b3 _b6) (ordsucc meg_Empty))))))) ((λ (: _b7 (-> set (-> set Prop))) (famunion_ext omega (λ (: _b8 set) (ap (SNo_sqrtaux _b0 _b2 _b8) meg_Empty)) (λ (: _b8 set) (ap (SNo_sqrtaux _b0 _b3 _b8) meg_Empty)) (λ (: _b8 set) (λ (: _b9 (In _b8 omega)) ((λ (: _b10 set) (λ (: _b11 set) (λ (: _b12 (∀ (: _b12 (-> set Prop)) (-> (_b12 _b11) (_b12 _b10)))) (λ (: _b13 (-> set (-> set Prop))) (_b12 (λ (: _b14 set) (-> (_b13 _b14 _b11) (_b13 _b11 _b14))) (λ (: _b14 (_b13 _b11 _b11)) _b14)))))) (ap (SNo_sqrtaux _b0 _b2 _b8) meg_Empty) (ap (SNo_sqrtaux _b0 _b3 _b8) meg_Empty) (λ (: _b10 (-> set Prop)) (λ (: _b11 (_b10 (ap (SNo_sqrtaux _b0 _b3 _b8) meg_Empty))) ((λ (: _b12 (-> set (-> set Prop))) (SNo_sqrtaux_ext _b0 _b1 _b2 _b3 _b4 _b8 (omega_nat_p _b8 _b9) (λ (: _b13 set) (λ (: _b14 set) (_b12 (ap _b13 meg_Empty) (ap _b14 meg_Empty)))))) (λ (: _b12 set) _b10) _b11)))))) (λ (: _b8 set) (λ (: _b9 set) (_b7 (SNoCut _b8 (famunion omega (λ (: _b10 set) (ap (SNo_sqrtaux _b0 _b2 _b10) (ordsucc meg_Empty))))) (SNoCut _b9 (famunion omega (λ (: _b10 set) (ap (SNo_sqrtaux _b0 _b2 _b10) (ordsucc meg_Empty)))))))))) (λ (: _b7 set) _b5) ((λ (: _b7 (-> set (-> set Prop))) (famunion_ext omega (λ (: _b8 set) (ap (SNo_sqrtaux _b0 _b2 _b8) (ordsucc meg_Empty))) (λ (: _b8 set) (ap (SNo_sqrtaux _b0 _b3 _b8) (ordsucc meg_Empty))) (λ (: _b8 set) (λ (: _b9 (In _b8 omega)) ((λ (: _b10 set) (λ (: _b11 set) (λ (: _b12 (∀ (: _b12 (-> set Prop)) (-> (_b12 _b11) (_b12 _b10)))) (λ (: _b13 (-> set (-> set Prop))) (_b12 (λ (: _b14 set) (-> (_b13 _b14 _b11) (_b13 _b11 _b14))) (λ (: _b14 (_b13 _b11 _b11)) _b14)))))) (ap (SNo_sqrtaux _b0 _b2 _b8) (ordsucc meg_Empty)) (ap (SNo_sqrtaux _b0 _b3 _b8) (ordsucc meg_Empty)) (λ (: _b10 (-> set Prop)) (λ (: _b11 (_b10 (ap (SNo_sqrtaux _b0 _b3 _b8) (ordsucc meg_Empty)))) ((λ (: _b12 (-> set (-> set Prop))) (SNo_sqrtaux_ext _b0 _b1 _b2 _b3 _b4 _b8 (omega_nat_p _b8 _b9) (λ (: _b13 set) (λ (: _b14 set) (_b12 (ap _b13 (ordsucc meg_Empty)) (ap _b14 (ordsucc meg_Empty))))))) (λ (: _b12 set) _b10) _b11)))))) (λ (: _b8 set) (λ (: _b9 set) (_b7 (SNoCut (famunion omega (λ (: _b10 set) (ap (SNo_sqrtaux _b0 _b3 _b10) meg_Empty))) _b8) (SNoCut (famunion omega (λ (: _b10 set) (ap (SNo_sqrtaux _b0 _b3 _b10) meg_Empty))) _b9)))))) (λ (: _b7 set) _b5) _b6)))))))))))
```
Proof (Lean):
```lean
exact ((SNo_rec_i_eq (fun v1 : set => (fun v2 : (set -> set) => ((SNoCut ((famunion omega) (fun v3 : set => ((ap (((SNo_sqrtaux v1) v2) v3)) Empty)))) ((famunion omega) (fun v4 : set => ((ap (((SNo_sqrtaux v1) v2) v4)) (ordsucc Empty)))))))) (fun v5 : set => (fun v6 : (SNo v5) => (fun v7 : (set -> set) => (fun v8 : (set -> set) => (fun v9 : (forall v10 : set, (((In v10) (SNoS_ (SNoLev v5))) -> (((eq set) (v7 v10)) (v8 v10)))) => ((((fun v11 : set => (fun v12 : set => (fun v13 : (forall v14 : (set -> Prop), ((v14 v12) -> (v14 v11))) => (fun v15 : (set -> (set -> Prop)) => ((v13 (fun v16 : set => (((v15 v16) v12) -> ((v15 v12) v16)))) (fun v17 : ((v15 v12) v12) => v17)))))) ((SNoCut ((famunion omega) (fun v18 : set => ((ap (((SNo_sqrtaux v5) v7) v18)) Empty)))) ((famunion omega) (fun v19 : set => ((ap (((SNo_sqrtaux v5) v7) v19)) (ordsucc Empty)))))) ((SNoCut ((famunion omega) (fun v20 : set => ((ap (((SNo_sqrtaux v5) v8) v20)) Empty)))) ((famunion omega) (fun v21 : set => ((ap (((SNo_sqrtaux v5) v8) v21)) (ordsucc Empty)))))) (fun v22 : (set -> Prop) => (fun v23 : (v22 ((SNoCut ((famunion omega) (fun v24 : set => ((ap (((SNo_sqrtaux v5) v8) v24)) Empty)))) ((famunion omega) (fun v25 : set => ((ap (((SNo_sqrtaux v5) v8) v25)) (ordsucc Empty)))))) => (((fun v26 : (set -> (set -> Prop)) => (((((famunion_ext omega) (fun v27 : set => ((ap (((SNo_sqrtaux v5) v7) v27)) Empty))) (fun v28 : set => ((ap (((SNo_sqrtaux v5) v8) v28)) Empty))) (fun v29 : set => (fun v30 : ((In v29) omega) => ((((fun v31 : set => (fun v32 : set => (fun v33 : (forall v34 : (set -> Prop), ((v34 v32) -> (v34 v31))) => (fun v35 : (set -> (set -> Prop)) => ((v33 (fun v36 : set => (((v35 v36) v32) -> ((v35 v32) v36)))) (fun v37 : ((v35 v32) v32) => v37)))))) ((ap (((SNo_sqrtaux v5) v7) v29)) Empty)) ((ap (((SNo_sqrtaux v5) v8) v29)) Empty)) (fun v38 : (set -> Prop) => (fun v39 : (v38 ((ap (((SNo_sqrtaux v5) v8) v29)) Empty)) => (((fun v40 : (set -> (set -> Prop)) => ((((((((SNo_sqrtaux_ext v5) v6) v7) v8) v9) v29) ((omega_nat_p v29) v30)) (fun v41 : set => (fun v42 : set => ((v40 ((ap v41) Empty)) ((ap v42) Empty)))))) (fun v43 : set => v38)) v39))))))) (fun v44 : set => (fun v45 : set => ((v26 ((SNoCut v44) ((famunion omega) (fun v46 : set => ((ap (((SNo_sqrtaux v5) v7) v46)) (ordsucc Empty)))))) ((SNoCut v45) ((famunion omega) (fun v47 : set => ((ap (((SNo_sqrtaux v5) v7) v47)) (ordsucc Empty)))))))))) (fun v48 : set => v22)) (((fun v49 : (set -> (set -> Prop)) => (((((famunion_ext omega) (fun v50 : set => ((ap (((SNo_sqrtaux v5) v7) v50)) (ordsucc Empty)))) (fun v51 : set => ((ap (((SNo_sqrtaux v5) v8) v51)) (ordsucc Empty)))) (fun v52 : set => (fun v53 : ((In v52) omega) => ((((fun v54 : set => (fun v55 : set => (fun v56 : (forall v57 : (set -> Prop), ((v57 v55) -> (v57 v54))) => (fun v58 : (set -> (set -> Prop)) => ((v56 (fun v59 : set => (((v58 v59) v55) -> ((v58 v55) v59)))) (fun v60 : ((v58 v55) v55) => v60)))))) ((ap (((SNo_sqrtaux v5) v7) v52)) (ordsucc Empty))) ((ap (((SNo_sqrtaux v5) v8) v52)) (ordsucc Empty))) (fun v61 : (set -> Prop) => (fun v62 : (v61 ((ap (((SNo_sqrtaux v5) v8) v52)) (ordsucc Empty))) => (((fun v63 : (set -> (set -> Prop)) => ((((((((SNo_sqrtaux_ext v5) v6) v7) v8) v9) v52) ((omega_nat_p v52) v53)) (fun v64 : set => (fun v65 : set => ((v63 ((ap v64) (ordsucc Empty))) ((ap v65) (ordsucc Empty))))))) (fun v66 : set => v61)) v62))))))) (fun v67 : set => (fun v68 : set => ((v49 ((SNoCut ((famunion omega) (fun v69 : set => ((ap (((SNo_sqrtaux v5) v8) v69)) Empty)))) v67)) ((SNoCut ((famunion omega) (fun v70 : set => ((ap (((SNo_sqrtaux v5) v8) v70)) Empty)))) v68)))))) (fun v71 : set => v22)) v23)))))))))))
```

## SNoLt_trichotomy_or_impred (#589)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x16079 : set, (forall x16080 : set, ((SNo x16079) -> ((SNo x16080) -> (forall x16081 : Prop, ((((SNoLt x16079) x16080) -> x16081) -> (((((eq set) x16079) x16080) -> x16081) -> ((((SNoLt x16080) x16079) -> x16081) -> x16081))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (or3E (SNoLt _b0 _b1) (eq set _b0 _b1) (SNoLt _b1 _b0) (SNoLt_trichotomy_or _b0 _b1 _b2 _b3))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => ((((or3E ((SNoLt v1) v2)) (((eq set) v1) v2)) ((SNoLt v2) v1)) ((((SNoLt_trichotomy_or v1) v2) v3) v4))))))
```

## add_SNo_Lt3 (#750)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x22999 : set, (forall x23000 : set, (forall x23001 : set, (forall x23002 : set, ((SNo x22999) -> ((SNo x23000) -> ((SNo x23001) -> ((SNo x23002) -> (((SNoLt x22999) x23001) -> (((SNoLt x23000) x23002) -> ((SNoLt ((add_SNo x22999) x23000)) ((add_SNo x23001) x23002))))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 (SNo _b0)) (λ (: _b5 (SNo _b1)) (λ (: _b6 (SNo _b2)) (λ (: _b7 (SNo _b3)) (λ (: _b8 (SNoLt _b0 _b2)) (λ (: _b9 (SNoLt _b1 _b3)) (SNoLt_tra (add_SNo _b0 _b1) (add_SNo _b2 _b1) (add_SNo _b2 _b3) (SNo_add_SNo _b0 _b1 _b4 _b5) (SNo_add_SNo _b2 _b1 _b6 _b5) (SNo_add_SNo _b2 _b3 _b6 _b7) (add_SNo_Lt1 _b0 _b1 _b2 _b4 _b5 _b6 _b8) (add_SNo_Lt2 _b2 _b1 _b3 _b6 _b5 _b7 _b9))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : set => (fun v5 : (SNo v1) => (fun v6 : (SNo v2) => (fun v7 : (SNo v3) => (fun v8 : (SNo v4) => (fun v9 : ((SNoLt v1) v3) => (fun v10 : ((SNoLt v2) v4) => ((((((((SNoLt_tra ((add_SNo v1) v2)) ((add_SNo v3) v2)) ((add_SNo v3) v4)) ((((SNo_add_SNo v1) v2) v5) v6)) ((((SNo_add_SNo v3) v2) v7) v6)) ((((SNo_add_SNo v3) v4) v7) v8)) (((((((add_SNo_Lt1 v1) v2) v3) v5) v6) v7) v9)) (((((((add_SNo_Lt2 v3) v2) v4) v7) v6) v8) v10))))))))))))
```

## add_SNo_Le3 (#751)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x23013 : set, (forall x23014 : set, (forall x23015 : set, (forall x23016 : set, ((SNo x23013) -> ((SNo x23014) -> ((SNo x23015) -> ((SNo x23016) -> (((SNoLe x23013) x23015) -> (((SNoLe x23014) x23016) -> ((SNoLe ((add_SNo x23013) x23014)) ((add_SNo x23015) x23016))))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 (SNo _b0)) (λ (: _b5 (SNo _b1)) (λ (: _b6 (SNo _b2)) (λ (: _b7 (SNo _b3)) (λ (: _b8 (SNoLe _b0 _b2)) (λ (: _b9 (SNoLe _b1 _b3)) (SNoLe_tra (add_SNo _b0 _b1) (add_SNo _b2 _b1) (add_SNo _b2 _b3) (SNo_add_SNo _b0 _b1 _b4 _b5) (SNo_add_SNo _b2 _b1 _b6 _b5) (SNo_add_SNo _b2 _b3 _b6 _b7) (add_SNo_Le1 _b0 _b1 _b2 _b4 _b5 _b6 _b8) (add_SNo_Le2 _b2 _b1 _b3 _b6 _b5 _b7 _b9))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : set => (fun v5 : (SNo v1) => (fun v6 : (SNo v2) => (fun v7 : (SNo v3) => (fun v8 : (SNo v4) => (fun v9 : ((SNoLe v1) v3) => (fun v10 : ((SNoLe v2) v4) => ((((((((SNoLe_tra ((add_SNo v1) v2)) ((add_SNo v3) v2)) ((add_SNo v3) v4)) ((((SNo_add_SNo v1) v2) v5) v6)) ((((SNo_add_SNo v3) v2) v7) v6)) ((((SNo_add_SNo v3) v4) v7) v8)) (((((((add_SNo_Le1 v1) v2) v3) v5) v6) v7) v9)) (((((((add_SNo_Le2 v3) v2) v4) v7) v6) v8) v10))))))))))))
```

## add_SNo_Le1_cancel (#784)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x25181 : set, (forall x25182 : set, (forall x25183 : set, ((SNo x25181) -> ((SNo x25182) -> ((SNo x25183) -> (((SNoLe ((add_SNo x25181) x25182)) ((add_SNo x25183) x25182)) -> ((SNoLe x25181) x25183))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) (λ (: _b6 (SNoLe (add_SNo _b0 _b1) (add_SNo _b2 _b1))) ((λ (: _b7 (eq set (add_SNo (add_SNo _b0 _b1) (minus_SNo _b1)) _b0)) ((λ (: _b8 (eq set (add_SNo (add_SNo _b2 _b1) (minus_SNo _b1)) _b2)) (_b7 (λ (: _b9 set) (λ (: _b10 set) (SNoLe _b9 _b2))) (_b8 (λ (: _b9 set) (λ (: _b10 set) (SNoLe (add_SNo (add_SNo _b0 _b1) (minus_SNo _b1)) _b9))) (add_SNo_Le1 (add_SNo _b0 _b1) (minus_SNo _b1) (add_SNo _b2 _b1) (SNo_add_SNo _b0 _b1 _b3 _b4) (SNo_minus_SNo _b1 _b4) (SNo_add_SNo _b2 _b1 _b5 _b4) _b6)))) (add_SNo_minus_R2 _b2 _b1 _b5 _b4))) (add_SNo_minus_R2 _b0 _b1 _b3 _b4)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => (fun v7 : ((SNoLe ((add_SNo v1) v2)) ((add_SNo v3) v2)) => ((fun v8 : (((eq set) ((add_SNo ((add_SNo v1) v2)) (minus_SNo v2))) v1) => ((fun v9 : (((eq set) ((add_SNo ((add_SNo v3) v2)) (minus_SNo v2))) v3) => ((v8 (fun v10 : set => (fun v11 : set => ((SNoLe v10) v3)))) ((v9 (fun v12 : set => (fun v13 : set => ((SNoLe ((add_SNo ((add_SNo v1) v2)) (minus_SNo v2))) v12)))) (((((((add_SNo_Le1 ((add_SNo v1) v2)) (minus_SNo v2)) ((add_SNo v3) v2)) ((((SNo_add_SNo v1) v2) v4) v5)) ((SNo_minus_SNo v2) v5)) ((((SNo_add_SNo v3) v2) v6) v5)) v7)))) ((((add_SNo_minus_R2 v3) v2) v6) v5))) ((((add_SNo_minus_R2 v1) v2) v4) v5)))))))))
```

## add_SNo_minus_Le2 (#803)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x25592 : set, (forall x25593 : set, (forall x25594 : set, ((SNo x25592) -> ((SNo x25593) -> ((SNo x25594) -> (((SNoLe x25594) ((add_SNo x25592) (minus_SNo x25593))) -> ((SNoLe ((add_SNo x25594) x25593)) x25592))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) (λ (: _b6 (SNoLe _b2 (add_SNo _b0 (minus_SNo _b1)))) (add_SNo_Le1_cancel (add_SNo _b2 _b1) (minus_SNo _b1) _b0 (SNo_add_SNo _b2 _b1 _b5 _b4) (SNo_minus_SNo _b1 _b4) _b3 (add_SNo_assoc _b2 _b1 (minus_SNo _b1) _b5 _b4 (SNo_minus_SNo _b1 _b4) (λ (: _b7 set) (λ (: _b8 set) (SNoLe _b7 (add_SNo _b0 (minus_SNo _b1))))) (add_SNo_minus_SNo_rinv _b1 _b4 (λ (: _b7 set) (λ (: _b8 set) (SNoLe (add_SNo _b2 _b8) (add_SNo _b0 (minus_SNo _b1))))) (add_SNo_0R _b2 _b5 (λ (: _b7 set) (λ (: _b8 set) (SNoLe _b8 (add_SNo _b0 (minus_SNo _b1))))) _b6)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => (fun v7 : ((SNoLe v3) ((add_SNo v1) (minus_SNo v2))) => (((((((add_SNo_Le1_cancel ((add_SNo v3) v2)) (minus_SNo v2)) v1) ((((SNo_add_SNo v3) v2) v6) v5)) ((SNo_minus_SNo v2) v5)) v4) ((((((((add_SNo_assoc v3) v2) (minus_SNo v2)) v6) v5) ((SNo_minus_SNo v2) v5)) (fun v8 : set => (fun v9 : set => ((SNoLe v8) ((add_SNo v1) (minus_SNo v2)))))) ((((add_SNo_minus_SNo_rinv v2) v5) (fun v10 : set => (fun v11 : set => ((SNoLe ((add_SNo v3) v11)) ((add_SNo v1) (minus_SNo v2)))))) ((((add_SNo_0R v3) v6) (fun v12 : set => (fun v13 : set => ((SNoLe v13) ((add_SNo v1) (minus_SNo v2)))))) v7)))))))))))
```

## add_SNo_minus_Le2b (#804)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x25608 : set, (forall x25609 : set, (forall x25610 : set, ((SNo x25608) -> ((SNo x25609) -> ((SNo x25610) -> (((SNoLe ((add_SNo x25610) x25609)) x25608) -> ((SNoLe x25610) ((add_SNo x25608) (minus_SNo x25609))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) (λ (: _b6 (SNoLe (add_SNo _b2 _b1) _b0)) (add_SNo_Le1_cancel _b2 _b1 (add_SNo _b0 (minus_SNo _b1)) _b5 _b4 (SNo_add_SNo _b0 (minus_SNo _b1) _b3 (SNo_minus_SNo _b1 _b4)) (add_SNo_assoc _b0 (minus_SNo _b1) _b1 _b3 (SNo_minus_SNo _b1 _b4) _b4 (λ (: _b7 set) (λ (: _b8 set) (SNoLe (add_SNo _b2 _b1) _b7))) (add_SNo_minus_SNo_linv _b1 _b4 (λ (: _b7 set) (λ (: _b8 set) (SNoLe (add_SNo _b2 _b1) (add_SNo _b0 _b8)))) (add_SNo_0R _b0 _b3 (λ (: _b7 set) (λ (: _b8 set) (SNoLe (add_SNo _b2 _b1) _b8))) _b6)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => (fun v7 : ((SNoLe ((add_SNo v3) v2)) v1) => (((((((add_SNo_Le1_cancel v3) v2) ((add_SNo v1) (minus_SNo v2))) v6) v5) ((((SNo_add_SNo v1) (minus_SNo v2)) v4) ((SNo_minus_SNo v2) v5))) ((((((((add_SNo_assoc v1) (minus_SNo v2)) v2) v4) ((SNo_minus_SNo v2) v5)) v5) (fun v8 : set => (fun v9 : set => ((SNoLe ((add_SNo v3) v2)) v8)))) ((((add_SNo_minus_SNo_linv v2) v5) (fun v10 : set => (fun v11 : set => ((SNoLe ((add_SNo v3) v2)) ((add_SNo v1) v11))))) ((((add_SNo_0R v1) v4) (fun v12 : set => (fun v13 : set => ((SNoLe ((add_SNo v3) v2)) v13)))) v7)))))))))))
```

## add_SNo_minus_Le1b (#821)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x26064 : set, (forall x26065 : set, (forall x26066 : set, ((SNo x26064) -> ((SNo x26065) -> ((SNo x26066) -> (((SNoLe x26064) ((add_SNo x26066) x26065)) -> ((SNoLe ((add_SNo x26064) (minus_SNo x26065))) x26066))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) (λ (: _b6 (SNoLe _b0 (add_SNo _b2 _b1))) (add_SNo_Le1_cancel (add_SNo _b0 (minus_SNo _b1)) _b1 _b2 (SNo_add_SNo _b0 (minus_SNo _b1) _b3 (SNo_minus_SNo _b1 _b4)) _b4 _b5 (add_SNo_assoc _b0 (minus_SNo _b1) _b1 _b3 (SNo_minus_SNo _b1 _b4) _b4 (λ (: _b7 set) (λ (: _b8 set) (SNoLe _b7 (add_SNo _b2 _b1)))) (add_SNo_minus_SNo_linv _b1 _b4 (λ (: _b7 set) (λ (: _b8 set) (SNoLe (add_SNo _b0 _b8) (add_SNo _b2 _b1)))) (add_SNo_0R _b0 _b3 (λ (: _b7 set) (λ (: _b8 set) (SNoLe _b8 (add_SNo _b2 _b1)))) _b6)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => (fun v7 : ((SNoLe v1) ((add_SNo v3) v2)) => (((((((add_SNo_Le1_cancel ((add_SNo v1) (minus_SNo v2))) v2) v3) ((((SNo_add_SNo v1) (minus_SNo v2)) v4) ((SNo_minus_SNo v2) v5))) v5) v6) ((((((((add_SNo_assoc v1) (minus_SNo v2)) v2) v4) ((SNo_minus_SNo v2) v5)) v5) (fun v8 : set => (fun v9 : set => ((SNoLe v8) ((add_SNo v3) v2))))) ((((add_SNo_minus_SNo_linv v2) v5) (fun v10 : set => (fun v11 : set => ((SNoLe ((add_SNo v1) v11)) ((add_SNo v3) v2))))) ((((add_SNo_0R v1) v4) (fun v12 : set => (fun v13 : set => ((SNoLe v13) ((add_SNo v3) v2))))) v7)))))))))))
```

## add_SNo_minus_Le1b3 (#822)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x26080 : set, (forall x26081 : set, (forall x26082 : set, (forall x26083 : set, ((SNo x26080) -> ((SNo x26081) -> ((SNo x26082) -> ((SNo x26083) -> (((SNoLe ((add_SNo x26080) x26081)) ((add_SNo x26083) x26082)) -> ((SNoLe ((add_SNo x26080) ((add_SNo x26081) (minus_SNo x26082)))) x26083))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 (SNo _b0)) (λ (: _b5 (SNo _b1)) (λ (: _b6 (SNo _b2)) (λ (: _b7 (SNo _b3)) (λ (: _b8 (SNoLe (add_SNo _b0 _b1) (add_SNo _b3 _b2))) (add_SNo_assoc _b0 _b1 (minus_SNo _b2) _b4 _b5 (SNo_minus_SNo _b2 _b6) (λ (: _b9 set) (λ (: _b10 set) (SNoLe _b10 _b3))) (add_SNo_minus_Le1b (add_SNo _b0 _b1) _b2 _b3 (SNo_add_SNo _b0 _b1 _b4 _b5) _b6 _b7 _b8)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : set => (fun v5 : (SNo v1) => (fun v6 : (SNo v2) => (fun v7 : (SNo v3) => (fun v8 : (SNo v4) => (fun v9 : ((SNoLe ((add_SNo v1) v2)) ((add_SNo v4) v3)) => ((((((((add_SNo_assoc v1) v2) (minus_SNo v3)) v5) v6) ((SNo_minus_SNo v3) v7)) (fun v10 : set => (fun v11 : set => ((SNoLe v11) v4)))) (((((((add_SNo_minus_Le1b ((add_SNo v1) v2)) v3) v4) ((((SNo_add_SNo v1) v2) v5) v6)) v7) v8) v9)))))))))))
```

## add_SNo_minus_Le12b3 (#823)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x26095 : set, (forall x26096 : set, (forall x26097 : set, (forall x26098 : set, (forall x26099 : set, (forall x26100 : set, ((SNo x26095) -> ((SNo x26096) -> ((SNo x26097) -> ((SNo x26098) -> ((SNo x26099) -> ((SNo x26100) -> (((SNoLe ((add_SNo x26095) ((add_SNo x26096) x26100))) ((add_SNo x26098) ((add_SNo x26099) x26097))) -> ((SNoLe ((add_SNo x26095) ((add_SNo x26096) (minus_SNo x26097)))) ((add_SNo x26098) ((add_SNo x26099) (minus_SNo x26100)))))))))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 set) (λ (: _b5 set) (λ (: _b6 (SNo _b0)) (λ (: _b7 (SNo _b1)) (λ (: _b8 (SNo _b2)) (λ (: _b9 (SNo _b3)) (λ (: _b10 (SNo _b4)) (λ (: _b11 (SNo _b5)) (λ (: _b12 (SNoLe (add_SNo _b0 (add_SNo _b1 _b5)) (add_SNo _b3 (add_SNo _b4 _b2)))) ((λ (: _b13 (SNo (minus_SNo _b5))) (add_SNo_minus_Le1b3 _b0 _b1 _b2 (add_SNo _b3 (add_SNo _b4 (minus_SNo _b5))) _b6 _b7 _b8 (SNo_add_SNo_3 _b3 _b4 (minus_SNo _b5) _b9 _b10 _b13) (add_SNo_assoc _b3 _b4 (minus_SNo _b5) _b9 _b10 _b13 (λ (: _b14 set) (λ (: _b15 set) (SNoLe (add_SNo _b0 _b1) (add_SNo _b15 _b2)))) (add_SNo_com_3b_1_2 (add_SNo _b3 _b4) (minus_SNo _b5) _b2 (SNo_add_SNo _b3 _b4 _b9 _b10) _b13 _b8 (λ (: _b14 set) (λ (: _b15 set) (SNoLe (add_SNo _b0 _b1) _b15))) (add_SNo_minus_Le2b (add_SNo (add_SNo _b3 _b4) _b2) _b5 (add_SNo _b0 _b1) (SNo_add_SNo (add_SNo _b3 _b4) _b2 (SNo_add_SNo _b3 _b4 _b9 _b10) _b8) _b11 (SNo_add_SNo _b0 _b1 _b6 _b7) (add_SNo_assoc _b0 _b1 _b5 _b6 _b7 _b11 (λ (: _b14 set) (λ (: _b15 set) (SNoLe _b14 (add_SNo (add_SNo _b3 _b4) _b2)))) (add_SNo_assoc _b3 _b4 _b2 _b9 _b10 _b8 (λ (: _b14 set) (λ (: _b15 set) (SNoLe (add_SNo _b0 (add_SNo _b1 _b5)) _b14))) _b12))))))) (SNo_minus_SNo _b5 _b11)))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : set => (fun v5 : set => (fun v6 : set => (fun v7 : (SNo v1) => (fun v8 : (SNo v2) => (fun v9 : (SNo v3) => (fun v10 : (SNo v4) => (fun v11 : (SNo v5) => (fun v12 : (SNo v6) => (fun v13 : ((SNoLe ((add_SNo v1) ((add_SNo v2) v6))) ((add_SNo v4) ((add_SNo v5) v3))) => ((fun v14 : (SNo (minus_SNo v6)) => (((((((((add_SNo_minus_Le1b3 v1) v2) v3) ((add_SNo v4) ((add_SNo v5) (minus_SNo v6)))) v7) v8) v9) ((((((SNo_add_SNo_3 v4) v5) (minus_SNo v6)) v10) v11) v14)) ((((((((add_SNo_assoc v4) v5) (minus_SNo v6)) v10) v11) v14) (fun v15 : set => (fun v16 : set => ((SNoLe ((add_SNo v1) v2)) ((add_SNo v16) v3))))) ((((((((add_SNo_com_3b_1_2 ((add_SNo v4) v5)) (minus_SNo v6)) v3) ((((SNo_add_SNo v4) v5) v10) v11)) v14) v9) (fun v17 : set => (fun v18 : set => ((SNoLe ((add_SNo v1) v2)) v18)))) (((((((add_SNo_minus_Le2b ((add_SNo ((add_SNo v4) v5)) v3)) v6) ((add_SNo v1) v2)) ((((SNo_add_SNo ((add_SNo v4) v5)) v3) ((((SNo_add_SNo v4) v5) v10) v11)) v9)) v12) ((((SNo_add_SNo v1) v2) v7) v8)) ((((((((add_SNo_assoc v1) v2) v6) v7) v8) v12) (fun v19 : set => (fun v20 : set => ((SNoLe v19) ((add_SNo ((add_SNo v4) v5)) v3))))) ((((((((add_SNo_assoc v4) v5) v3) v10) v11) v9) (fun v21 : set => (fun v22 : set => ((SNoLe ((add_SNo v1) ((add_SNo v2) v6))) v21)))) v13))))))) ((SNo_minus_SNo v6) v12)))))))))))))))
```

## nonneg_mul_SNo_Le (#863)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33366 : set, (forall x33367 : set, (forall x33368 : set, ((SNo x33366) -> (((SNoLe Empty) x33366) -> ((SNo x33367) -> ((SNo x33368) -> (((SNoLe x33367) x33368) -> ((SNoLe ((mul_SNo x33366) x33367)) ((mul_SNo x33366) x33368))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNoLe meg_Empty _b0)) (λ (: _b5 (SNo _b1)) (λ (: _b6 (SNo _b2)) (λ (: _b7 (SNoLe _b1 _b2)) ((λ (: _b8 (eq set (add_SNo (mul_SNo meg_Empty _b2) (mul_SNo _b0 _b1)) (mul_SNo _b0 _b1))) ((λ (: _b9 (eq set (add_SNo (mul_SNo _b0 _b2) (mul_SNo meg_Empty _b1)) (mul_SNo _b0 _b2))) (_b8 (λ (: _b10 set) (λ (: _b11 set) (SNoLe _b10 (mul_SNo _b0 _b2)))) (_b9 (λ (: _b10 set) (λ (: _b11 set) (SNoLe (add_SNo (mul_SNo meg_Empty _b2) (mul_SNo _b0 _b1)) _b10))) (mul_SNo_Le _b0 _b2 meg_Empty _b1 _b3 _b6 SNo_0 _b5 _b4 _b7)))) ((λ (: _b9 set) (λ (: _b10 set) (λ (: _b11 (∀ (: _b11 (-> set Prop)) (-> (_b11 _b10) (_b11 _b9)))) (λ (: _b12 (-> set (-> set Prop))) (_b11 (λ (: _b13 set) (-> (_b12 _b13 _b10) (_b12 _b10 _b13))) (λ (: _b13 (_b12 _b10 _b10)) _b13)))))) (add_SNo (mul_SNo _b0 _b2) (mul_SNo meg_Empty _b1)) (mul_SNo _b0 _b2) (λ (: _b9 (-> set Prop)) (λ (: _b10 (_b9 (mul_SNo _b0 _b2))) ((λ (: _b11 set) (λ (: _b12 set) (λ (: _b13 (∀ (: _b13 (-> set Prop)) (-> (_b13 _b12) (_b13 _b11)))) (λ (: _b14 (-> set (-> set Prop))) (_b13 (λ (: _b15 set) (-> (_b14 _b15 _b12) (_b14 _b12 _b15))) (λ (: _b15 (_b14 _b12 _b12)) _b15)))))) (add_SNo (mul_SNo _b0 _b2) (mul_SNo meg_Empty _b1)) (add_SNo (mul_SNo _b0 _b2) meg_Empty) (λ (: _b11 (-> set Prop)) (λ (: _b12 (_b11 (add_SNo (mul_SNo _b0 _b2) meg_Empty))) ((λ (: _b13 (-> set (-> set Prop))) (mul_SNo_zeroL _b1 _b5 (λ (: _b14 set) (λ (: _b15 set) (_b13 (add_SNo (mul_SNo _b0 _b2) _b14) (add_SNo (mul_SNo _b0 _b2) _b15)))))) (λ (: _b13 set) _b11) _b12))) (λ (: _b11 set) _b9) (add_SNo_0R (mul_SNo _b0 _b2) (SNo_mul_SNo _b0 _b2 _b3 _b6) (λ (: _b11 set) _b9) _b10))))))) ((λ (: _b8 set) (λ (: _b9 set) (λ (: _b10 (∀ (: _b10 (-> set Prop)) (-> (_b10 _b9) (_b10 _b8)))) (λ (: _b11 (-> set (-> set Prop))) (_b10 (λ (: _b12 set) (-> (_b11 _b12 _b9) (_b11 _b9 _b12))) (λ (: _b12 (_b11 _b9 _b9)) _b12)))))) (add_SNo (mul_SNo meg_Empty _b2) (mul_SNo _b0 _b1)) (mul_SNo _b0 _b1) (λ (: _b8 (-> set Prop)) (λ (: _b9 (_b8 (mul_SNo _b0 _b1))) ((λ (: _b10 set) (λ (: _b11 set) (λ (: _b12 (∀ (: _b12 (-> set Prop)) (-> (_b12 _b11) (_b12 _b10)))) (λ (: _b13 (-> set (-> set Prop))) (_b12 (λ (: _b14 set) (-> (_b13 _b14 _b11) (_b13 _b11 _b14))) (λ (: _b14 (_b13 _b11 _b11)) _b14)))))) (add_SNo (mul_SNo meg_Empty _b2) (mul_SNo _b0 _b1)) (add_SNo meg_Empty (mul_SNo _b0 _b1)) (λ (: _b10 (-> set Prop)) (λ (: _b11 (_b10 (add_SNo meg_Empty (mul_SNo _b0 _b1)))) ((λ (: _b12 (-> set (-> set Prop))) (mul_SNo_zeroL _b2 _b6 (λ (: _b13 set) (λ (: _b14 set) (_b12 (add_SNo _b13 (mul_SNo _b0 _b1)) (add_SNo _b14 (mul_SNo _b0 _b1))))))) (λ (: _b12 set) _b10) _b11))) (λ (: _b10 set) _b8) (add_SNo_0L (mul_SNo _b0 _b1) (SNo_mul_SNo _b0 _b1 _b3 _b5) (λ (: _b10 set) _b8) _b9))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : ((SNoLe Empty) v1) => (fun v6 : (SNo v2) => (fun v7 : (SNo v3) => (fun v8 : ((SNoLe v2) v3) => ((fun v9 : (((eq set) ((add_SNo ((mul_SNo Empty) v3)) ((mul_SNo v1) v2))) ((mul_SNo v1) v2)) => ((fun v10 : (((eq set) ((add_SNo ((mul_SNo v1) v3)) ((mul_SNo Empty) v2))) ((mul_SNo v1) v3)) => ((v9 (fun v11 : set => (fun v12 : set => ((SNoLe v11) ((mul_SNo v1) v3))))) ((v10 (fun v13 : set => (fun v14 : set => ((SNoLe ((add_SNo ((mul_SNo Empty) v3)) ((mul_SNo v1) v2))) v13)))) ((((((((((mul_SNo_Le v1) v3) Empty) v2) v4) v7) SNo_0) v6) v5) v8)))) ((((fun v15 : set => (fun v16 : set => (fun v17 : (forall v18 : (set -> Prop), ((v18 v16) -> (v18 v15))) => (fun v19 : (set -> (set -> Prop)) => ((v17 (fun v20 : set => (((v19 v20) v16) -> ((v19 v16) v20)))) (fun v21 : ((v19 v16) v16) => v21)))))) ((add_SNo ((mul_SNo v1) v3)) ((mul_SNo Empty) v2))) ((mul_SNo v1) v3)) (fun v22 : (set -> Prop) => (fun v23 : (v22 ((mul_SNo v1) v3)) => ((((((fun v24 : set => (fun v25 : set => (fun v26 : (forall v27 : (set -> Prop), ((v27 v25) -> (v27 v24))) => (fun v28 : (set -> (set -> Prop)) => ((v26 (fun v29 : set => (((v28 v29) v25) -> ((v28 v25) v29)))) (fun v30 : ((v28 v25) v25) => v30)))))) ((add_SNo ((mul_SNo v1) v3)) ((mul_SNo Empty) v2))) ((add_SNo ((mul_SNo v1) v3)) Empty)) (fun v31 : (set -> Prop) => (fun v32 : (v31 ((add_SNo ((mul_SNo v1) v3)) Empty)) => (((fun v33 : (set -> (set -> Prop)) => (((mul_SNo_zeroL v2) v6) (fun v34 : set => (fun v35 : set => ((v33 ((add_SNo ((mul_SNo v1) v3)) v34)) ((add_SNo ((mul_SNo v1) v3)) v35)))))) (fun v36 : set => v31)) v32)))) (fun v37 : set => v22)) ((((add_SNo_0R ((mul_SNo v1) v3)) ((((SNo_mul_SNo v1) v3) v4) v7)) (fun v38 : set => v22)) v23))))))) ((((fun v39 : set => (fun v40 : set => (fun v41 : (forall v42 : (set -> Prop), ((v42 v40) -> (v42 v39))) => (fun v43 : (set -> (set -> Prop)) => ((v41 (fun v44 : set => (((v43 v44) v40) -> ((v43 v40) v44)))) (fun v45 : ((v43 v40) v40) => v45)))))) ((add_SNo ((mul_SNo Empty) v3)) ((mul_SNo v1) v2))) ((mul_SNo v1) v2)) (fun v46 : (set -> Prop) => (fun v47 : (v46 ((mul_SNo v1) v2)) => ((((((fun v48 : set => (fun v49 : set => (fun v50 : (forall v51 : (set -> Prop), ((v51 v49) -> (v51 v48))) => (fun v52 : (set -> (set -> Prop)) => ((v50 (fun v53 : set => (((v52 v53) v49) -> ((v52 v49) v53)))) (fun v54 : ((v52 v49) v49) => v54)))))) ((add_SNo ((mul_SNo Empty) v3)) ((mul_SNo v1) v2))) ((add_SNo Empty) ((mul_SNo v1) v2))) (fun v55 : (set -> Prop) => (fun v56 : (v55 ((add_SNo Empty) ((mul_SNo v1) v2))) => (((fun v57 : (set -> (set -> Prop)) => (((mul_SNo_zeroL v3) v7) (fun v58 : set => (fun v59 : set => ((v57 ((add_SNo v58) ((mul_SNo v1) v2))) ((add_SNo v59) ((mul_SNo v1) v2))))))) (fun v60 : set => v55)) v56)))) (fun v61 : set => v46)) ((((add_SNo_0L ((mul_SNo v1) v2)) ((((SNo_mul_SNo v1) v2) v4) v6)) (fun v62 : set => v46)) v47))))))))))))))
```

## nonneg_mul_SNo_Le' (#867)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33521 : set, (forall x33522 : set, (forall x33523 : set, ((SNo x33521) -> ((SNo x33522) -> ((SNo x33523) -> (((SNoLe Empty) x33523) -> (((SNoLe x33521) x33522) -> ((SNoLe ((mul_SNo x33521) x33523)) ((mul_SNo x33522) x33523))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNo _b1)) (λ (: _b5 (SNo _b2)) (λ (: _b6 (SNoLe meg_Empty _b2)) (λ (: _b7 (SNoLe _b0 _b1)) (mul_SNo_com _b0 _b2 _b3 _b5 (λ (: _b8 set) (λ (: _b9 set) (SNoLe _b9 (mul_SNo _b1 _b2)))) (mul_SNo_com _b1 _b2 _b4 _b5 (λ (: _b8 set) (λ (: _b9 set) (SNoLe (mul_SNo _b2 _b0) _b9))) (nonneg_mul_SNo_Le _b2 _b0 _b1 _b5 _b6 _b3 _b4 _b7)))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : (SNo v2) => (fun v6 : (SNo v3) => (fun v7 : ((SNoLe Empty) v3) => (fun v8 : ((SNoLe v1) v2) => ((((((mul_SNo_com v1) v3) v4) v6) (fun v9 : set => (fun v10 : set => ((SNoLe v10) ((mul_SNo v2) v3))))) ((((((mul_SNo_com v2) v3) v5) v6) (fun v11 : set => (fun v12 : set => ((SNoLe ((mul_SNo v3) v1)) v12)))) ((((((((nonneg_mul_SNo_Le v3) v1) v2) v6) v7) v4) v5) v8)))))))))))
```

## mul_SNo_Le1_nonneg_Le (#868)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33536 : set, (forall x33537 : set, ((SNo x33536) -> ((SNo x33537) -> (((SNoLe x33536) (ordsucc Empty)) -> (((SNoLe Empty) x33537) -> ((SNoLe ((mul_SNo x33536) x33537)) x33537)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (λ (: _b4 (SNoLe _b0 (ordsucc meg_Empty))) (λ (: _b5 (SNoLe meg_Empty _b1)) (mul_SNo_oneL _b1 _b3 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (mul_SNo _b0 _b1) _b6))) (nonneg_mul_SNo_Le' _b0 (ordsucc meg_Empty) _b1 _b2 SNo_1 _b3 _b5 _b4))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => (fun v5 : ((SNoLe v1) (ordsucc Empty)) => (fun v6 : ((SNoLe Empty) v2) => ((((mul_SNo_oneL v2) v4) (fun v7 : set => (fun v8 : set => ((SNoLe ((mul_SNo v1) v2)) v7)))) ((((((((nonneg_mul_SNo_Le' v1) (ordsucc Empty)) v2) v3) SNo_1) v4) v6) v5))))))))
```

## nonneg_mul_SNo_Le2 (#870)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33562 : set, (forall x33563 : set, (forall x33564 : set, (forall x33565 : set, ((SNo x33562) -> ((SNo x33563) -> ((SNo x33564) -> ((SNo x33565) -> (((SNoLe Empty) x33562) -> (((SNoLe Empty) x33563) -> (((SNoLe x33562) x33564) -> (((SNoLe x33563) x33565) -> ((SNoLe ((mul_SNo x33562) x33563)) ((mul_SNo x33564) x33565))))))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 (SNo _b0)) (λ (: _b5 (SNo _b1)) (λ (: _b6 (SNo _b2)) (λ (: _b7 (SNo _b3)) (λ (: _b8 (SNoLe meg_Empty _b0)) (λ (: _b9 (SNoLe meg_Empty _b1)) (λ (: _b10 (SNoLe _b0 _b2)) (λ (: _b11 (SNoLe _b1 _b3)) (SNoLe_tra (mul_SNo _b0 _b1) (mul_SNo _b0 _b3) (mul_SNo _b2 _b3) (SNo_mul_SNo _b0 _b1 _b4 _b5) (SNo_mul_SNo _b0 _b3 _b4 _b7) (SNo_mul_SNo _b2 _b3 _b6 _b7) (nonneg_mul_SNo_Le _b0 _b1 _b3 _b4 _b8 _b5 _b7 _b11) (nonneg_mul_SNo_Le' _b0 _b2 _b3 _b4 _b6 _b7 (SNoLe_tra meg_Empty _b1 _b3 SNo_0 _b5 _b7 _b9 _b11) _b10))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : set => (fun v5 : (SNo v1) => (fun v6 : (SNo v2) => (fun v7 : (SNo v3) => (fun v8 : (SNo v4) => (fun v9 : ((SNoLe Empty) v1) => (fun v10 : ((SNoLe Empty) v2) => (fun v11 : ((SNoLe v1) v3) => (fun v12 : ((SNoLe v2) v4) => ((((((((SNoLe_tra ((mul_SNo v1) v2)) ((mul_SNo v1) v4)) ((mul_SNo v3) v4)) ((((SNo_mul_SNo v1) v2) v5) v6)) ((((SNo_mul_SNo v1) v4) v5) v8)) ((((SNo_mul_SNo v3) v4) v7) v8)) ((((((((nonneg_mul_SNo_Le v1) v2) v4) v5) v9) v6) v8) v12)) ((((((((nonneg_mul_SNo_Le' v1) v3) v4) v5) v7) v8) ((((((((SNoLe_tra Empty) v2) v4) SNo_0) v6) v8) v10) v12)) v11))))))))))))))
```

## mul_SNo_nonneg_nonneg (#875)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33658 : set, (forall x33659 : set, ((SNo x33658) -> ((SNo x33659) -> (((SNoLe Empty) x33658) -> (((SNoLe Empty) x33659) -> ((SNoLe Empty) ((mul_SNo x33658) x33659))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (λ (: _b4 (SNoLe meg_Empty _b0)) (λ (: _b5 (SNoLe meg_Empty _b1)) (add_SNo_0R meg_Empty SNo_0 (λ (: _b6 set) (λ (: _b7 set) (SNoLe _b6 (mul_SNo _b0 _b1)))) (add_SNo_0R (mul_SNo _b0 _b1) (SNo_mul_SNo _b0 _b1 _b2 _b3) (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo meg_Empty meg_Empty) _b6))) (mul_SNo_zeroR meg_Empty SNo_0 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo meg_Empty meg_Empty) (add_SNo (mul_SNo _b0 _b1) _b6)))) (mul_SNo_zeroR _b0 _b2 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo meg_Empty _b6) (add_SNo (mul_SNo _b0 _b1) (mul_SNo meg_Empty meg_Empty))))) (mul_SNo_zeroR _b1 _b3 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo _b6 (mul_SNo _b0 meg_Empty)) (add_SNo (mul_SNo _b0 _b1) (mul_SNo meg_Empty meg_Empty))))) (mul_SNo_com _b1 meg_Empty _b3 SNo_0 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo _b7 (mul_SNo _b0 meg_Empty)) (add_SNo (mul_SNo _b0 _b1) (mul_SNo meg_Empty meg_Empty))))) (mul_SNo_Le _b0 _b1 meg_Empty meg_Empty _b2 _b3 SNo_0 SNo_0 _b4 _b5)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => (fun v5 : ((SNoLe Empty) v1) => (fun v6 : ((SNoLe Empty) v2) => ((((add_SNo_0R Empty) SNo_0) (fun v7 : set => (fun v8 : set => ((SNoLe v7) ((mul_SNo v1) v2))))) ((((add_SNo_0R ((mul_SNo v1) v2)) ((((SNo_mul_SNo v1) v2) v3) v4)) (fun v9 : set => (fun v10 : set => ((SNoLe ((add_SNo Empty) Empty)) v9)))) ((((mul_SNo_zeroR Empty) SNo_0) (fun v11 : set => (fun v12 : set => ((SNoLe ((add_SNo Empty) Empty)) ((add_SNo ((mul_SNo v1) v2)) v11))))) ((((mul_SNo_zeroR v1) v3) (fun v13 : set => (fun v14 : set => ((SNoLe ((add_SNo Empty) v13)) ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo Empty) Empty)))))) ((((mul_SNo_zeroR v2) v4) (fun v15 : set => (fun v16 : set => ((SNoLe ((add_SNo v15) ((mul_SNo v1) Empty))) ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo Empty) Empty)))))) ((((((mul_SNo_com v2) Empty) v4) SNo_0) (fun v17 : set => (fun v18 : set => ((SNoLe ((add_SNo v18) ((mul_SNo v1) Empty))) ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo Empty) Empty)))))) ((((((((((mul_SNo_Le v1) v2) Empty) Empty) v3) v4) SNo_0) SNo_0) v5) v6)))))))))))))
```

## nonpos_mul_SNo_Le (#878)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x33708 : set, (forall x33709 : set, (forall x33710 : set, ((SNo x33708) -> (((SNoLe x33708) Empty) -> ((SNo x33709) -> ((SNo x33710) -> (((SNoLe x33710) x33709) -> ((SNoLe ((mul_SNo x33708) x33709)) ((mul_SNo x33708) x33710))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (SNo _b0)) (λ (: _b4 (SNoLe _b0 meg_Empty)) (λ (: _b5 (SNo _b1)) (λ (: _b6 (SNo _b2)) (λ (: _b7 (SNoLe _b2 _b1)) ((λ (: _b8 (eq set (add_SNo (mul_SNo _b0 _b1) (mul_SNo meg_Empty _b2)) (mul_SNo _b0 _b1))) ((λ (: _b9 (eq set (add_SNo (mul_SNo meg_Empty _b1) (mul_SNo _b0 _b2)) (mul_SNo _b0 _b2))) (_b8 (λ (: _b10 set) (λ (: _b11 set) (SNoLe _b10 (mul_SNo _b0 _b2)))) (_b9 (λ (: _b10 set) (λ (: _b11 set) (SNoLe (add_SNo (mul_SNo _b0 _b1) (mul_SNo meg_Empty _b2)) _b10))) (mul_SNo_Le meg_Empty _b1 _b0 _b2 SNo_0 _b5 _b3 _b6 _b4 _b7)))) ((λ (: _b9 set) (λ (: _b10 set) (λ (: _b11 (∀ (: _b11 (-> set Prop)) (-> (_b11 _b10) (_b11 _b9)))) (λ (: _b12 (-> set (-> set Prop))) (_b11 (λ (: _b13 set) (-> (_b12 _b13 _b10) (_b12 _b10 _b13))) (λ (: _b13 (_b12 _b10 _b10)) _b13)))))) (add_SNo (mul_SNo meg_Empty _b1) (mul_SNo _b0 _b2)) (mul_SNo _b0 _b2) (λ (: _b9 (-> set Prop)) (λ (: _b10 (_b9 (mul_SNo _b0 _b2))) ((λ (: _b11 set) (λ (: _b12 set) (λ (: _b13 (∀ (: _b13 (-> set Prop)) (-> (_b13 _b12) (_b13 _b11)))) (λ (: _b14 (-> set (-> set Prop))) (_b13 (λ (: _b15 set) (-> (_b14 _b15 _b12) (_b14 _b12 _b15))) (λ (: _b15 (_b14 _b12 _b12)) _b15)))))) (add_SNo (mul_SNo meg_Empty _b1) (mul_SNo _b0 _b2)) (add_SNo meg_Empty (mul_SNo _b0 _b2)) (λ (: _b11 (-> set Prop)) (λ (: _b12 (_b11 (add_SNo meg_Empty (mul_SNo _b0 _b2)))) ((λ (: _b13 (-> set (-> set Prop))) (mul_SNo_zeroL _b1 _b5 (λ (: _b14 set) (λ (: _b15 set) (_b13 (add_SNo _b14 (mul_SNo _b0 _b2)) (add_SNo _b15 (mul_SNo _b0 _b2))))))) (λ (: _b13 set) _b11) _b12))) (λ (: _b11 set) _b9) (add_SNo_0L (mul_SNo _b0 _b2) (SNo_mul_SNo _b0 _b2 _b3 _b6) (λ (: _b11 set) _b9) _b10))))))) ((λ (: _b8 set) (λ (: _b9 set) (λ (: _b10 (∀ (: _b10 (-> set Prop)) (-> (_b10 _b9) (_b10 _b8)))) (λ (: _b11 (-> set (-> set Prop))) (_b10 (λ (: _b12 set) (-> (_b11 _b12 _b9) (_b11 _b9 _b12))) (λ (: _b12 (_b11 _b9 _b9)) _b12)))))) (add_SNo (mul_SNo _b0 _b1) (mul_SNo meg_Empty _b2)) (mul_SNo _b0 _b1) (λ (: _b8 (-> set Prop)) (λ (: _b9 (_b8 (mul_SNo _b0 _b1))) ((λ (: _b10 set) (λ (: _b11 set) (λ (: _b12 (∀ (: _b12 (-> set Prop)) (-> (_b12 _b11) (_b12 _b10)))) (λ (: _b13 (-> set (-> set Prop))) (_b12 (λ (: _b14 set) (-> (_b13 _b14 _b11) (_b13 _b11 _b14))) (λ (: _b14 (_b13 _b11 _b11)) _b14)))))) (add_SNo (mul_SNo _b0 _b1) (mul_SNo meg_Empty _b2)) (add_SNo (mul_SNo _b0 _b1) meg_Empty) (λ (: _b10 (-> set Prop)) (λ (: _b11 (_b10 (add_SNo (mul_SNo _b0 _b1) meg_Empty))) ((λ (: _b12 (-> set (-> set Prop))) (mul_SNo_zeroL _b2 _b6 (λ (: _b13 set) (λ (: _b14 set) (_b12 (add_SNo (mul_SNo _b0 _b1) _b13) (add_SNo (mul_SNo _b0 _b1) _b14)))))) (λ (: _b12 set) _b10) _b11))) (λ (: _b10 set) _b8) (add_SNo_0R (mul_SNo _b0 _b1) (SNo_mul_SNo _b0 _b1 _b3 _b5) (λ (: _b10 set) _b8) _b9))))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : (SNo v1) => (fun v5 : ((SNoLe v1) Empty) => (fun v6 : (SNo v2) => (fun v7 : (SNo v3) => (fun v8 : ((SNoLe v3) v2) => ((fun v9 : (((eq set) ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo Empty) v3))) ((mul_SNo v1) v2)) => ((fun v10 : (((eq set) ((add_SNo ((mul_SNo Empty) v2)) ((mul_SNo v1) v3))) ((mul_SNo v1) v3)) => ((v9 (fun v11 : set => (fun v12 : set => ((SNoLe v11) ((mul_SNo v1) v3))))) ((v10 (fun v13 : set => (fun v14 : set => ((SNoLe ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo Empty) v3))) v13)))) ((((((((((mul_SNo_Le Empty) v2) v1) v3) SNo_0) v6) v4) v7) v5) v8)))) ((((fun v15 : set => (fun v16 : set => (fun v17 : (forall v18 : (set -> Prop), ((v18 v16) -> (v18 v15))) => (fun v19 : (set -> (set -> Prop)) => ((v17 (fun v20 : set => (((v19 v20) v16) -> ((v19 v16) v20)))) (fun v21 : ((v19 v16) v16) => v21)))))) ((add_SNo ((mul_SNo Empty) v2)) ((mul_SNo v1) v3))) ((mul_SNo v1) v3)) (fun v22 : (set -> Prop) => (fun v23 : (v22 ((mul_SNo v1) v3)) => ((((((fun v24 : set => (fun v25 : set => (fun v26 : (forall v27 : (set -> Prop), ((v27 v25) -> (v27 v24))) => (fun v28 : (set -> (set -> Prop)) => ((v26 (fun v29 : set => (((v28 v29) v25) -> ((v28 v25) v29)))) (fun v30 : ((v28 v25) v25) => v30)))))) ((add_SNo ((mul_SNo Empty) v2)) ((mul_SNo v1) v3))) ((add_SNo Empty) ((mul_SNo v1) v3))) (fun v31 : (set -> Prop) => (fun v32 : (v31 ((add_SNo Empty) ((mul_SNo v1) v3))) => (((fun v33 : (set -> (set -> Prop)) => (((mul_SNo_zeroL v2) v6) (fun v34 : set => (fun v35 : set => ((v33 ((add_SNo v34) ((mul_SNo v1) v3))) ((add_SNo v35) ((mul_SNo v1) v3))))))) (fun v36 : set => v31)) v32)))) (fun v37 : set => v22)) ((((add_SNo_0L ((mul_SNo v1) v3)) ((((SNo_mul_SNo v1) v3) v4) v7)) (fun v38 : set => v22)) v23))))))) ((((fun v39 : set => (fun v40 : set => (fun v41 : (forall v42 : (set -> Prop), ((v42 v40) -> (v42 v39))) => (fun v43 : (set -> (set -> Prop)) => ((v41 (fun v44 : set => (((v43 v44) v40) -> ((v43 v40) v44)))) (fun v45 : ((v43 v40) v40) => v45)))))) ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo Empty) v3))) ((mul_SNo v1) v2)) (fun v46 : (set -> Prop) => (fun v47 : (v46 ((mul_SNo v1) v2)) => ((((((fun v48 : set => (fun v49 : set => (fun v50 : (forall v51 : (set -> Prop), ((v51 v49) -> (v51 v48))) => (fun v52 : (set -> (set -> Prop)) => ((v50 (fun v53 : set => (((v52 v53) v49) -> ((v52 v49) v53)))) (fun v54 : ((v52 v49) v49) => v54)))))) ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo Empty) v3))) ((add_SNo ((mul_SNo v1) v2)) Empty)) (fun v55 : (set -> Prop) => (fun v56 : (v55 ((add_SNo ((mul_SNo v1) v2)) Empty)) => (((fun v57 : (set -> (set -> Prop)) => (((mul_SNo_zeroL v3) v7) (fun v58 : set => (fun v59 : set => ((v57 ((add_SNo ((mul_SNo v1) v2)) v58)) ((add_SNo ((mul_SNo v1) v2)) v59)))))) (fun v60 : set => v55)) v56)))) (fun v61 : set => v46)) ((((add_SNo_0R ((mul_SNo v1) v2)) ((((SNo_mul_SNo v1) v2) v4) v6)) (fun v62 : set => v46)) v47))))))))))))))
```

## mul_SNo_nonpos_nonneg (#909)

Found by: repair0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x36863 : set, (forall x36864 : set, ((SNo x36863) -> ((SNo x36864) -> (((SNoLe x36863) Empty) -> (((SNoLe Empty) x36864) -> ((SNoLe ((mul_SNo x36863) x36864)) Empty)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (SNo _b0)) (λ (: _b3 (SNo _b1)) (λ (: _b4 (SNoLe _b0 meg_Empty)) (λ (: _b5 (SNoLe meg_Empty _b1)) (add_SNo_0R meg_Empty SNo_0 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (mul_SNo _b0 _b1) _b6))) (add_SNo_0R (mul_SNo _b0 _b1) (SNo_mul_SNo _b0 _b1 _b2 _b3) (λ (: _b6 set) (λ (: _b7 set) (SNoLe _b6 (add_SNo meg_Empty meg_Empty)))) (mul_SNo_zeroR _b0 _b2 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo (mul_SNo _b0 _b1) meg_Empty) (add_SNo meg_Empty _b6)))) (mul_SNo_zeroR _b1 _b3 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo (mul_SNo _b0 _b1) meg_Empty) (add_SNo _b6 (mul_SNo _b0 meg_Empty))))) (mul_SNo_zeroR meg_Empty SNo_0 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo (mul_SNo _b0 _b1) _b6) (add_SNo (mul_SNo _b1 meg_Empty) (mul_SNo _b0 meg_Empty))))) (mul_SNo_com _b1 meg_Empty _b3 SNo_0 (λ (: _b6 set) (λ (: _b7 set) (SNoLe (add_SNo (mul_SNo _b0 _b1) (mul_SNo meg_Empty meg_Empty)) (add_SNo _b7 (mul_SNo _b0 meg_Empty))))) (mul_SNo_Le meg_Empty _b1 _b0 meg_Empty SNo_0 _b3 _b2 SNo_0 _b4 _b5)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (SNo v1) => (fun v4 : (SNo v2) => (fun v5 : ((SNoLe v1) Empty) => (fun v6 : ((SNoLe Empty) v2) => ((((add_SNo_0R Empty) SNo_0) (fun v7 : set => (fun v8 : set => ((SNoLe ((mul_SNo v1) v2)) v7)))) ((((add_SNo_0R ((mul_SNo v1) v2)) ((((SNo_mul_SNo v1) v2) v3) v4)) (fun v9 : set => (fun v10 : set => ((SNoLe v9) ((add_SNo Empty) Empty))))) ((((mul_SNo_zeroR v1) v3) (fun v11 : set => (fun v12 : set => ((SNoLe ((add_SNo ((mul_SNo v1) v2)) Empty)) ((add_SNo Empty) v11))))) ((((mul_SNo_zeroR v2) v4) (fun v13 : set => (fun v14 : set => ((SNoLe ((add_SNo ((mul_SNo v1) v2)) Empty)) ((add_SNo v13) ((mul_SNo v1) Empty)))))) ((((mul_SNo_zeroR Empty) SNo_0) (fun v15 : set => (fun v16 : set => ((SNoLe ((add_SNo ((mul_SNo v1) v2)) v15)) ((add_SNo ((mul_SNo v2) Empty)) ((mul_SNo v1) Empty)))))) ((((((mul_SNo_com v2) Empty) v4) SNo_0) (fun v17 : set => (fun v18 : set => ((SNoLe ((add_SNo ((mul_SNo v1) v2)) ((mul_SNo Empty) Empty))) ((add_SNo v18) ((mul_SNo v1) Empty)))))) ((((((((((mul_SNo_Le Empty) v2) v1) Empty) SNo_0) v4) v3) SNo_0) v5) v6)))))))))))))
```

## famunionI (#126)

Found by: new2.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x904 : set, (forall x905 : (set -> set), (forall x906 : set, (forall x907 : set, (((In x906) x904) -> (((In x907) (x905 x906)) -> ((In x907) ((famunion x904) (fun x908 : set => (x905 x908))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 set) (λ (: _b4 (In _b2 _b0)) (λ (: _b5 (In _b3 (_b1 _b2))) (UnionI (Repl _b0 (λ (: _b6 set) (_b1 _b6))) _b3 (_b1 _b2) _b5 (ReplI _b0 _b1 _b2 _b4))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : set => (fun v5 : ((In v3) v1) => (fun v6 : ((In v4) (v2 v3)) => (((((UnionI ((Repl v1) (fun v7 : set => (v2 v7)))) v4) (v2 v3)) v6) ((((ReplI v1) v2) v3) v5))))))))
```

## ReplSepI (#141)

Found by: new2.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1147 : set, (forall x1148 : (set -> Prop), (forall x1149 : (set -> set), (forall x1150 : set, (((In x1150) x1147) -> ((x1148 x1150) -> ((In (x1149 x1150)) (((ReplSep x1147) (fun x1151 : set => (x1148 x1151))) (fun x1152 : set => (x1149 x1152))))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set Prop)) (λ (: _b2 (-> set set)) (λ (: _b3 set) (λ (: _b4 (In _b3 _b0)) (λ (: _b5 (_b1 _b3)) (ReplI (Sep _b0 (λ (: _b6 set) (_b1 _b6))) _b2 _b3 (SepI _b0 _b1 _b3 _b4 _b5))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> Prop) => (fun v3 : (set -> set) => (fun v4 : set => (fun v5 : ((In v4) v1) => (fun v6 : (v2 v4) => ((((ReplI ((Sep v1) (fun v7 : set => (v2 v7)))) v3) v4) (((((SepI v1) v2) v4) v5) v6))))))))
```

## binintersect_Subq_eq_1 (#151)

Found by: new2.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1250 : set, (forall x1251 : set, (((Subq x1250) x1251) -> (((eq set) ((binintersect x1250) x1251)) x1250))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (Subq _b0 _b1)) (set_ext (binintersect _b0 _b1) _b0 (binintersect_Subq_1 _b0 _b1) (λ (: _b3 set) (λ (: _b4 (In _b3 _b0)) (binintersectI _b0 _b1 _b3 _b4 (_b2 _b3 _b4))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((Subq v1) v2) => ((((set_ext ((binintersect v1) v2)) v1) ((binintersect_Subq_1 v1) v2)) (fun v4 : set => (fun v5 : ((In v4) v1) => (((((binintersectI v1) v2) v4) v5) ((v3 v4) v5))))))))
```

## binintersectE (#146)

Found by: new3.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1222 : set, (forall x1223 : set, (forall x1224 : set, (((In x1224) ((binintersect x1222) x1223)) -> ((and ((In x1224) x1222)) ((In x1224) x1223))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (binintersect _b0 _b1))) (SepE _b0 (λ (: _b4 set) (In _b4 _b1)) _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((binintersect v1) v2)) => ((((SepE v1) (fun v5 : set => ((In v5) v2))) v3) v4)))))
```

## setminusI (#156)

Found by: new3.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1278 : set, (forall x1279 : set, (forall x1280 : set, (((In x1280) x1278) -> (((nIn x1280) x1279) -> ((In x1280) ((setminus x1278) x1279)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 (nIn _b2 _b1)) (SepI _b0 (λ (: _b5 set) (nIn _b5 _b1)) _b2 _b3 _b4))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) v1) => (fun v5 : ((nIn v3) v2) => (((((SepI v1) (fun v6 : set => ((nIn v6) v2))) v3) v4) v5))))))
```

## setminusE (#157)

Found by: new3.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1287 : set, (forall x1288 : set, (forall x1289 : set, (((In x1289) ((setminus x1287) x1288)) -> ((and ((In x1289) x1287)) ((nIn x1289) x1288))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 (setminus _b0 _b1))) (SepE _b0 (λ (: _b4 set) (nIn _b4 _b1)) _b2 _b3)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) ((setminus v1) v2)) => ((((SepE v1) (fun v5 : set => ((nIn v5) v2))) v3) v4)))))
```

## If_ii_1 (#268)

Found by: new3.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3454 : Prop, (forall x3455 : (set -> set), (forall x3456 : (set -> set), (x3454 -> (((eq (set -> set)) (((If_ii x3454) x3455) x3456)) x3455)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 (-> set set)) (λ (: _b2 (-> set set)) (λ (: _b3 _b0) (func_ext set set (If_ii _b0 _b1 _b2) _b1 (λ (: _b4 set) (eq_i_tra (If_ii _b0 _b1 _b2 _b4) (If_i _b0 (_b1 _b4) (_b2 _b4)) (_b1 _b4) (set_ext (If_ii _b0 _b1 _b2 _b4) (If_i _b0 (_b1 _b4) (_b2 _b4)) (λ (: _b5 set) (λ (: _b6 (In _b5 (If_ii _b0 _b1 _b2 _b4))) _b6)) (λ (: _b5 set) (λ (: _b6 (In _b5 (If_i _b0 (_b1 _b4) (_b2 _b4)))) _b6))) (If_i_1 _b0 (_b1 _b4) (_b2 _b4) _b3))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : (set -> set) => (fun v3 : (set -> set) => (fun v4 : v1 => (((((func_ext set) set) (((If_ii v1) v2) v3)) v2) (fun v5 : set => (((((eq_i_tra ((((If_ii v1) v2) v3) v5)) (((If_i v1) (v2 v5)) (v3 v5))) (v2 v5)) ((((set_ext ((((If_ii v1) v2) v3) v5)) (((If_i v1) (v2 v5)) (v3 v5))) (fun v6 : set => (fun v7 : ((In v6) ((((If_ii v1) v2) v3) v5)) => v7))) (fun v8 : set => (fun v9 : ((In v8) (((If_i v1) (v2 v5)) (v3 v5))) => v9)))) ((((If_i_1 v1) (v2 v5)) (v3 v5)) v4))))))))
```

## Inj0E (#404)

Found by: new3.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x10947 : set, (forall x10948 : set, (((In x10948) (Inj0 x10947)) -> ((ex set) (fun x10949 : set => ((and ((In x10949) x10947)) (((eq set) x10948) (Inj1 x10949))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 (Inj0 _b0))) (iffEL (In _b1 (Repl _b0 Inj1)) (ex set (λ (: _b3 set) (meg_and (In _b3 _b0) (eq set _b1 (Inj1 _b3))))) (ReplEq _b0 Inj1 _b1) _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) (Inj0 v1)) => ((((iffEL ((In v2) ((Repl v1) Inj1))) ((ex set) (fun v4 : set => ((and ((In v4) v1)) (((eq set) v2) (Inj1 v4)))))) (((ReplEq v1) Inj1) v2)) v3))))
```

## beta (#447)

Found by: new3.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11609 : set, (forall x11610 : (set -> set), (forall x11611 : set, (((In x11611) x11609) -> (((eq set) ((ap ((Sigma x11609) (fun x11612 : set => (x11610 x11612)))) x11611)) (x11610 x11611))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (set_ext (ap (Sigma _b0 _b1) _b2) (_b1 _b2) (λ (: _b4 set) (λ (: _b5 (In _b4 (ap (Sigma _b0 _b1) _b2))) (pair_Sigma_E1 _b0 _b1 _b2 _b4 (apE (Sigma _b0 _b1) _b2 _b4 _b5)))) (λ (: _b4 set) (λ (: _b5 (In _b4 (_b1 _b2))) (apI (Sigma _b0 _b1) _b2 _b4 (pair_Sigma _b0 _b1 _b2 _b3 _b4 _b5)))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) v1) => ((((set_ext ((ap ((Sigma v1) v2)) v3)) (v2 v3)) (fun v5 : set => (fun v6 : ((In v5) ((ap ((Sigma v1) v2)) v3)) => (((((pair_Sigma_E1 v1) v2) v3) v5) ((((apE ((Sigma v1) v2)) v3) v5) v6))))) (fun v7 : set => (fun v8 : ((In v7) (v2 v3)) => ((((apI ((Sigma v1) v2)) v3) v7) ((((((pair_Sigma v1) v2) v3) v4) v7) v8)))))))))
```

## SNoR_SNoS_ (#620)

Found by: new3.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17450 : set, ((Subq (SNoR x17450)) (SNoS_ (SNoLev x17450))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 (SNoR _b0))) (Subq_tra (Sep (SNoS_ (SNoLev _b0)) (SNoLt _b0)) (SNoS_ (SNoLev _b0)) (Sep (Power (SNoElts_ (SNoLev _b0))) (λ (: _b3 set) (ex set (λ (: _b4 set) (meg_and (In _b4 (SNoLev _b0)) (SNo_ _b4 _b3)))))) (Sep_Subq (SNoS_ (SNoLev _b0)) (SNoLt _b0)) (λ (: _b3 set) (λ (: _b4 (In _b3 (SNoS_ (SNoLev _b0)))) _b4)) _b1 _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) (SNoR v1)) => (((((((Subq_tra ((Sep (SNoS_ (SNoLev v1))) (SNoLt v1))) (SNoS_ (SNoLev v1))) ((Sep (Power (SNoElts_ (SNoLev v1)))) (fun v4 : set => ((ex set) (fun v5 : set => ((and ((In v5) (SNoLev v1))) ((SNo_ v5) v4))))))) ((Sep_Subq (SNoS_ (SNoLev v1))) (SNoLt v1))) (fun v6 : set => (fun v7 : ((In v6) (SNoS_ (SNoLev v1))) => v7))) v2) v3))))
```

## mul_nat_0R (#318)

Found by: cov0_ana.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4317 : set, (((eq set) ((mul_nat x4317) Empty)) Empty))
```
Proof (MeTTa):
```
(λ (: _b0 set) (nat_primrec_0 meg_Empty (λ (: _b1 set) (add_nat _b0))))
```
Proof (Lean):
```lean
exact (fun v1 : set => ((nat_primrec_0 Empty) (fun v2 : set => (add_nat v1))))
```

## mul_nat_SR (#319)

Found by: cov0_ana.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4321 : set, (forall x4322 : set, ((nat_p x4322) -> (((eq set) ((mul_nat x4321) (ordsucc x4322))) ((add_nat x4321) ((mul_nat x4321) x4322))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (nat_p _b1)) (nat_primrec_S meg_Empty (λ (: _b3 set) (add_nat _b0)) _b1 _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (nat_p v2) => ((((nat_primrec_S Empty) (fun v4 : set => (add_nat v1))) v2) v3))))
```

## not_nonneg_abs_SNo (#826)

Found by: cov0_ana.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x26127 : set, ((not ((SNoLe Empty) x26127)) -> (((eq set) (abs_SNo x26127)) (minus_SNo x26127))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (meg_not (SNoLe meg_Empty _b0))) (If_i_0 (SNoLe meg_Empty _b0) _b0 (minus_SNo _b0) _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (not ((SNoLe Empty) v1)) => ((((If_i_0 ((SNoLe Empty) v1)) v1) (minus_SNo v1)) v2)))
```

## Pi_SNo_0 (#948)

Found by: cov0_ana.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x38324 : (set -> set), (((eq set) ((Pi_SNo x38324) Empty)) (ordsucc Empty)))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set set)) (nat_primrec_0 (ordsucc meg_Empty) (λ (: _b1 set) (λ (: _b2 set) (mul_SNo _b2 (_b0 _b1))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> set) => ((nat_primrec_0 (ordsucc Empty)) (fun v2 : set => (fun v3 : set => ((mul_SNo v3) (v1 v2))))))
```

## If_iii_1 (#271)

Found by: cov0_rewrite.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x3475 : Prop, (forall x3476 : (set -> (set -> set)), (forall x3477 : (set -> (set -> set)), (x3475 -> (((eq (set -> (set -> set))) (((If_iii x3475) x3476) x3477)) x3476)))))
```
Proof (MeTTa):
```
(λ (: _b0 Prop) (λ (: _b1 (-> set (-> set set))) (λ (: _b2 (-> set (-> set set))) (λ (: _b3 _b0) (func_ext set (-> set set) (If_iii _b0 _b1 _b2) _b1 (λ (: _b4 set) (func_ext set set (If_iii _b0 _b1 _b2 _b4) (_b1 _b4) (λ (: _b5 set) (eq_i_tra (If_iii _b0 _b1 _b2 _b4 _b5) (If_i _b0 (_b1 _b4 _b5) (_b2 _b4 _b5)) (_b1 _b4 _b5) (set_ext (If_iii _b0 _b1 _b2 _b4 _b5) (If_i _b0 (_b1 _b4 _b5) (_b2 _b4 _b5)) (λ (: _b6 set) (λ (: _b7 (In _b6 (If_iii _b0 _b1 _b2 _b4 _b5))) _b7)) (λ (: _b6 set) (λ (: _b7 (In _b6 (If_i _b0 (_b1 _b4 _b5) (_b2 _b4 _b5)))) _b7))) (If_i_1 _b0 (_b1 _b4 _b5) (_b2 _b4 _b5) _b3 (λ (: _b6 set) (λ (: _b7 set) (eq set _b7 ((_b1 _b4) _b5)))) (λ (: _b6 (-> set (-> set Prop))) (λ (: _b7 (_b6 (_b1 _b4 _b5) (_b1 _b4 _b5))) _b7))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : Prop => (fun v2 : (set -> (set -> set)) => (fun v3 : (set -> (set -> set)) => (fun v4 : v1 => (((((func_ext set) (set -> set)) (((If_iii v1) v2) v3)) v2) (fun v5 : set => (((((func_ext set) set) ((((If_iii v1) v2) v3) v5)) (v2 v5)) (fun v6 : set => (((((eq_i_tra (((((If_iii v1) v2) v3) v5) v6)) (((If_i v1) ((v2 v5) v6)) ((v3 v5) v6))) ((v2 v5) v6)) ((((set_ext (((((If_iii v1) v2) v3) v5) v6)) (((If_i v1) ((v2 v5) v6)) ((v3 v5) v6))) (fun v7 : set => (fun v8 : ((In v7) (((((If_iii v1) v2) v3) v5) v6)) => v8))) (fun v9 : set => (fun v10 : ((In v9) (((If_i v1) ((v2 v5) v6)) ((v3 v5) v6))) => v10)))) ((((((If_i_1 v1) ((v2 v5) v6)) ((v3 v5) v6)) v4) (fun v11 : set => (fun v12 : set => (((eq set) v12) ((v2 v5) v6))))) (fun v13 : (set -> (set -> Prop)) => (fun v14 : ((v13 ((v2 v5) v6)) ((v2 v5) v6)) => v14))))))))))))
```

## exp_nat_S (#340)

Found by: cov0_rewrite.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4665 : set, (forall x4666 : set, ((nat_p x4666) -> (((eq set) ((exp_nat x4665) (ordsucc x4666))) ((mul_nat x4665) ((exp_nat x4665) x4666))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (nat_p _b1)) (nat_primrec_S (ordsucc meg_Empty) (λ (: _b3 set) (mul_nat _b0)) _b1 _b2))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : (nat_p v2) => ((((nat_primrec_S (ordsucc Empty)) (fun v4 : set => (mul_nat v1))) v2) v3))))
```

## pair_ap_0 (#450)

Found by: cov0_rewrite.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11640 : set, (forall x11641 : set, (((eq set) ((ap ((setsum x11640) x11641)) Empty)) x11640)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (proj0_ap_0 (setsum _b0 _b1) (λ (: _b2 set) (λ (: _b3 set) (eq set _b2 _b0))) (proj0_pair_eq _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (((proj0_ap_0 ((setsum v1) v2)) (fun v3 : set => (fun v4 : set => (((eq set) v3) v1)))) ((proj0_pair_eq v1) v2))))
```

## mul_nat_1R (#320)

Found by: m1.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4328 : set, (((eq set) ((mul_nat x4328) (ordsucc Empty))) x4328))
```
Proof (MeTTa):
```
(λ (: _b0 set) (mul_nat_SR _b0 meg_Empty nat_0 (λ (: _b1 set) (λ (: _b2 set) (eq set _b2 _b0))) (mul_nat_0R _b0 (λ (: _b1 set) (λ (: _b2 set) (eq set (add_nat _b0 _b2) _b0))) (add_nat_0R _b0))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (((((mul_nat_SR v1) Empty) nat_0) (fun v2 : set => (fun v3 : set => (((eq set) v3) v1)))) (((mul_nat_0R v1) (fun v4 : set => (fun v5 : set => (((eq set) ((add_nat v1) v5)) v1)))) (add_nat_0R v1))))
```

## Inj1NE2 (#401)

Found by: small0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x10937 : set, ((nIn (Inj1 x10937)) (Sing Empty)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (Inj1_eq _b0 (λ (: _b1 set) (λ (: _b2 set) (meg_not (In _b2 (Sing meg_Empty))))) (λ (: _b1 (In (binunion (Sing meg_Empty) (Repl _b0 Inj1)) (Sing meg_Empty))) (In_irref (binunion (Sing meg_Empty) (Repl _b0 Inj1)) (binunionI1 (Sing meg_Empty) (Repl _b0 Inj1) (binunion (Sing meg_Empty) (Repl _b0 Inj1)) _b1)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (((Inj1_eq v1) (fun v2 : set => (fun v3 : set => (not ((In v3) (Sing Empty)))))) (fun v4 : ((In ((binunion (Sing Empty)) ((Repl v1) Inj1))) (Sing Empty)) => ((In_irref ((binunion (Sing Empty)) ((Repl v1) Inj1))) ((((binunionI1 (Sing Empty)) ((Repl v1) Inj1)) ((binunion (Sing Empty)) ((Repl v1) Inj1))) v4)))))
```

## SNoL_SNoS_ (#619)

Found by: small0.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x17447 : set, ((Subq (SNoL x17447)) (SNoS_ (SNoLev x17447))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 (SNoL _b0))) (andEL (In _b1 (SNoS_ (SNoLev _b0))) ((λ (: _b3 set) (SNoLt _b3 _b0)) _b1) (SepE (SNoS_ (SNoLev _b0)) (λ (: _b3 set) (SNoLt _b3 _b0)) _b1 _b2)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : ((In v2) (SNoL v1)) => (((andEL ((In v2) (SNoS_ (SNoLev v1)))) ((fun v4 : set => ((SNoLt v4) v1)) v2)) ((((SepE (SNoS_ (SNoLev v1))) (fun v5 : set => ((SNoLt v5) v1))) v2) v3)))))
```

## add_nat_0R (#302)

Found by: small0b.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4058 : set, (((eq set) ((add_nat x4058) Empty)) x4058))
```
Proof (MeTTa):
```
(λ (: _b0 set) (nat_primrec_0 _b0 (λ (: _b1 set) ordsucc)))
```
Proof (Lean):
```lean
exact (fun v1 : set => ((nat_primrec_0 v1) (fun v2 : set => ordsucc)))
```

## Pi_nat_0 (#334)

Found by: small0b.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4567 : (set -> set), (((eq set) ((Pi_nat x4567) Empty)) (ordsucc Empty)))
```
Proof (MeTTa):
```
(λ (: _b0 (-> set set)) (nat_primrec_0 (ordsucc meg_Empty) (λ (: _b1 set) (λ (: _b2 set) (mul_nat _b2 (_b0 _b1))))))
```
Proof (Lean):
```lean
exact (fun v1 : (set -> set) => ((nat_primrec_0 (ordsucc Empty)) (fun v2 : set => (fun v3 : set => ((mul_nat v3) (v1 v2))))))
```

## exp_nat_0 (#339)

Found by: small0b.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4661 : set, (((eq set) ((exp_nat x4661) Empty)) (ordsucc Empty)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (nat_primrec_0 (ordsucc meg_Empty) (λ (: _b1 set) (mul_nat _b0))))
```
Proof (Lean):
```lean
exact (fun v1 : set => ((nat_primrec_0 (ordsucc Empty)) (fun v2 : set => (mul_nat v1))))
```

## omega_ordsucc (#360)

Found by: small0b.jsonl. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x5131 : set, (((In x5131) omega) -> ((In (ordsucc x5131)) omega)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 omega)) (nat_p_omega (ordsucc _b0) (nat_ordsucc _b0 (omega_nat_p _b0 _b1)))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) omega) => ((nat_p_omega (ordsucc v1)) ((nat_ordsucc v1) ((omega_nat_p v1) v2)))))
```

## binintersectI (#145)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x1213 : set, (forall x1214 : set, (forall x1215 : set, (((In x1215) x1213) -> (((In x1215) x1214) -> ((In x1215) ((binintersect x1213) x1214)))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 (In _b2 _b1)) (SepI _b0 (λ (: _b5 set) (In _b5 _b1)) _b2 _b3 _b4))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) v1) => (fun v5 : ((In v3) v2) => (((((SepI v1) (fun v6 : set => ((In v6) v2))) v3) v4) v5))))))
```

## tuple_2_setprod (#469)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11932 : set, (forall x11933 : set, (forall x11934 : set, (((In x11934) x11932) -> (forall x11935 : set, (((In x11935) x11933) -> ((In ((Sigma (ordsucc (ordsucc Empty))) (fun x11936 : set => (((If_i (((eq set) x11936) Empty)) x11934) x11935)))) ((setprod x11932) x11933))))))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (In _b2 _b0)) (λ (: _b4 set) (λ (: _b5 (In _b4 _b1)) (lamI2 _b0 (λ (: _b6 set) _b1) _b2 _b3 _b4 _b5)))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => (fun v3 : set => (fun v4 : ((In v3) v1) => (fun v5 : set => (fun v6 : ((In v5) v2) => ((((((lamI2 v1) (fun v7 : set => v2)) v3) v4) v5) v6)))))))
```

## Subq_rational_real (#1111)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : ((Subq rational) real)
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 rational)) (Subq_tra (Sep real (λ (: _b2 set) (ex set (λ (: _b3 set) (meg_and (In _b3 int) (ex set (λ (: _b4 set) (meg_and (In _b4 (setminus omega (Sing meg_Empty))) (eq set _b2 (div_SNo _b3 _b4)))))))))) real (Sep (SNoS_ (ordsucc omega)) (λ (: _b2 set) (meg_and (meg_and (neq set _b2 omega) (neq set _b2 (minus_SNo omega))) (∀ (: _b3 set) (-> (In _b3 (SNoS_ omega)) (-> (∀ (: _b5 set) (-> (In _b5 omega) (SNoLt (abs_SNo (add_SNo _b3 (minus_SNo _b2))) (eps_ _b5)))) (eq set _b3 _b2))))))) (Sep_Subq real (λ (: _b2 set) (ex set (λ (: _b3 set) (meg_and (In _b3 int) (ex set (λ (: _b4 set) (meg_and (In _b4 (setminus omega (Sing meg_Empty))) (eq set _b2 (div_SNo _b3 _b4)))))))))) (λ (: _b2 set) (λ (: _b3 (In _b2 real)) _b3)) _b0 _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) rational) => (((((((Subq_tra ((Sep real) (fun v3 : set => ((ex set) (fun v4 : set => ((and ((In v4) int)) ((ex set) (fun v5 : set => ((and ((In v5) ((setminus omega) (Sing Empty)))) (((eq set) v3) ((div_SNo v4) v5))))))))))) real) ((Sep (SNoS_ (ordsucc omega))) (fun v6 : set => ((and ((and (((neq set) v6) omega)) (((neq set) v6) (minus_SNo omega)))) (forall v7 : set, (((In v7) (SNoS_ omega)) -> ((forall v8 : set, (((In v8) omega) -> ((SNoLt (abs_SNo ((add_SNo v7) (minus_SNo v6)))) (eps_ v8)))) -> (((eq set) v7) v6)))))))) ((Sep_Subq real) (fun v9 : set => ((ex set) (fun v10 : set => ((and ((In v10) int)) ((ex set) (fun v11 : set => ((and ((In v11) ((setminus omega) (Sing Empty)))) (((eq set) v9) ((div_SNo v10) v11))))))))))) (fun v12 : set => (fun v13 : ((In v12) real) => v13))) v1) v2)))
```

## ap0_Sigma (#452)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11652 : set, (forall x11653 : (set -> set), (forall x11654 : set, (((In x11654) ((Sigma x11652) (fun x11655 : set => (x11653 x11655)))) -> ((In ((ap x11654) Empty)) x11652)))))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (-> set set)) (λ (: _b2 set) (λ (: _b3 (In _b2 (Sigma _b0 _b1))) (proj0_ap_0 _b2 (λ (: _b4 set) (λ (: _b5 set) (In _b4 _b0))) (andER (eq set (setsum (proj0 _b2) (proj1 _b2)) _b2) (In (proj0 _b2) _b0) (andEL (meg_and (eq set (setsum (proj0 _b2) (proj1 _b2)) _b2) (In (proj0 _b2) _b0)) (In (proj1 _b2) (_b1 (proj0 _b2))) (Sigma_eta_proj0_proj1 _b0 _b1 _b2 _b3))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (set -> set) => (fun v3 : set => (fun v4 : ((In v3) ((Sigma v1) v2)) => (((proj0_ap_0 v3) (fun v5 : set => (fun v6 : set => ((In v5) v1)))) (((andER (((eq set) ((setsum (proj0 v3)) (proj1 v3))) v3)) ((In (proj0 v3)) v1)) (((andEL ((and (((eq set) ((setsum (proj0 v3)) (proj1 v3))) v3)) ((In (proj0 v3)) v1))) ((In (proj1 v3)) (v2 (proj0 v3)))) ((((Sigma_eta_proj0_proj1 v1) v2) v3) v4))))))))
```

## tuple_2_0_eq (#464)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11874 : set, (forall x11875 : set, (((eq set) ((ap ((Sigma (ordsucc (ordsucc Empty))) (fun x11876 : set => (((If_i (((eq set) x11876) Empty)) x11874) x11875)))) Empty)) x11874)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (tuple_pair _b0 _b1 (λ (: _b2 set) (λ (: _b3 set) (eq set (ap _b2 meg_Empty) _b0))) (pair_ap_0 _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => ((((tuple_pair v1) v2) (fun v3 : set => (fun v4 : set => (((eq set) ((ap v3) Empty)) v1)))) ((pair_ap_0 v1) v2))))
```

## tuple_2_1_eq (#465)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x11884 : set, (forall x11885 : set, (((eq set) ((ap ((Sigma (ordsucc (ordsucc Empty))) (fun x11886 : set => (((If_i (((eq set) x11886) Empty)) x11884) x11885)))) (ordsucc Empty))) x11885)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 set) (tuple_pair _b0 _b1 (λ (: _b2 set) (λ (: _b3 set) (eq set (ap _b2 (ordsucc meg_Empty)) _b1))) (pair_ap_1 _b0 _b1))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : set => ((((tuple_pair v1) v2) (fun v3 : set => (fun v4 : set => (((eq set) ((ap v3) (ordsucc Empty))) v2)))) ((pair_ap_1 v1) v2))))
```

## SNoS_omega_diadic_rational_p (#1004)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x41177 : set, (((In x41177) (SNoS_ omega)) -> (diadic_rational_p x41177)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (In _b0 (SNoS_ omega))) (SNoS_E2 omega omega_ordinal _b0 _b1 (diadic_rational_p _b0) (λ (: _b2 (In (SNoLev _b0) omega)) (λ (: _b3 (ordinal (SNoLev _b0))) (λ (: _b4 (SNo _b0)) (λ (: _b5 (SNo_ (SNoLev _b0) _b0)) (SNoS_omega_diadic_rational_p_lem (SNoLev _b0) (omega_nat_p (SNoLev _b0) _b2) _b0 _b4 (_b4 (eq set (SNoLev _b0) (SNoLev _b0)) (λ (: _b6 set) (λ (: _b7 (meg_and (ordinal _b6) (SNo_ _b6 _b0))) (λ (: _b8 (-> set (-> set Prop))) (λ (: _b9 (_b8 (SNoLev _b0) (SNoLev _b0))) _b9)))))))))))))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : ((In v1) (SNoS_ omega)) => ((((((SNoS_E2 omega) omega_ordinal) v1) v2) (diadic_rational_p v1)) (fun v3 : ((In (SNoLev v1)) omega) => (fun v4 : (ordinal (SNoLev v1)) => (fun v5 : (SNo v1) => (fun v6 : ((SNo_ (SNoLev v1)) v1) => (((((SNoS_omega_diadic_rational_p_lem (SNoLev v1)) ((omega_nat_p (SNoLev v1)) v3)) v1) v5) ((v5 (((eq set) (SNoLev v1)) (SNoLev v1))) (fun v7 : set => (fun v8 : ((and (ordinal v7)) ((SNo_ v7) v1)) => (fun v9 : (set -> (set -> Prop)) => (fun v10 : ((v9 (SNoLev v1)) (SNoLev v1)) => v10)))))))))))))
```

## add_nat_1_1_2 (#305)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (((eq set) ((add_nat (ordsucc Empty)) (ordsucc Empty))) (ordsucc (ordsucc Empty)))
```
Proof (MeTTa):
```
(add_nat_SR (ordsucc meg_Empty) meg_Empty (λ (: _b0 (-> set Prop)) (λ (: _b1 (_b0 meg_Empty)) (λ (: _b2 (∀ (: _b2 set) (-> (_b0 _b2) (_b0 (ordsucc _b2))))) _b1))) (λ (: _b0 set) (λ (: _b1 set) (eq set _b1 (ordsucc (ordsucc meg_Empty))))) (add_nat_0R (ordsucc meg_Empty) (λ (: _b0 set) (λ (: _b1 set) (eq set (ordsucc _b1) (ordsucc (ordsucc meg_Empty))))) (λ (: _b0 (-> set (-> set Prop))) (λ (: _b1 (_b0 (ordsucc (ordsucc meg_Empty)) (ordsucc (ordsucc meg_Empty)))) _b1))))
```
Proof (Lean):
```lean
exact (((((add_nat_SR (ordsucc Empty)) Empty) (fun v1 : (set -> Prop) => (fun v2 : (v1 Empty) => (fun v3 : (forall v4 : set, ((v1 v4) -> (v1 (ordsucc v4)))) => v2)))) (fun v5 : set => (fun v6 : set => (((eq set) v6) (ordsucc (ordsucc Empty)))))) (((add_nat_0R (ordsucc Empty)) (fun v7 : set => (fun v8 : set => (((eq set) (ordsucc v8)) (ordsucc (ordsucc Empty)))))) (fun v9 : (set -> (set -> Prop)) => (fun v10 : ((v9 (ordsucc (ordsucc Empty))) (ordsucc (ordsucc Empty))) => v10))))
```

## add_nat_0L (#307)

Found by: sweep. MeTTa kernel: **ok**. Lean: **ok**.

Statement (Lean):
```lean
 : (forall x4117 : set, ((nat_p x4117) -> (((eq set) ((add_nat Empty) x4117)) x4117)))
```
Proof (MeTTa):
```
(λ (: _b0 set) (λ (: _b1 (nat_p _b0)) (nat_ind (λ (: _b2 set) (eq set (add_nat meg_Empty _b2) _b2)) (add_nat_0R meg_Empty) (λ (: _b2 set) (λ (: _b3 (nat_p _b2)) (λ (: _b4 (eq set (add_nat meg_Empty _b2) _b2)) (add_nat_SR meg_Empty _b2 _b3 (λ (: _b5 set) (λ (: _b6 set) (eq set _b6 (ordsucc _b2)))) (_b4 (λ (: _b5 set) (λ (: _b6 set) (eq set (ordsucc _b6) (ordsucc _b2)))) (λ (: _b5 (-> set (-> set Prop))) (λ (: _b6 (_b5 (ordsucc _b2) (ordsucc _b2))) _b6))))))) _b0 _b1)))
```
Proof (Lean):
```lean
exact (fun v1 : set => (fun v2 : (nat_p v1) => (((((nat_ind (fun v3 : set => (((eq set) ((add_nat Empty) v3)) v3))) (add_nat_0R Empty)) (fun v4 : set => (fun v5 : (nat_p v4) => (fun v6 : (((eq set) ((add_nat Empty) v4)) v4) => (((((add_nat_SR Empty) v4) v5) (fun v7 : set => (fun v8 : set => (((eq set) v8) (ordsucc v4))))) ((v6 (fun v9 : set => (fun v10 : set => (((eq set) (ordsucc v10)) (ordsucc v4))))) (fun v11 : (set -> (set -> Prop)) => (fun v12 : ((v11 (ordsucc v4)) (ordsucc v4)) => v12)))))))) v1) v2)))
```

