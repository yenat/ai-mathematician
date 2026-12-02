;; Tests of the chainer, in the style of the reference's tests.
;;   sh ~/petta-work/PeTTa/run.sh ./test_bc.metta --silent    prints (Test name pass|FAIL ...)
;;   cetta --lang petta@1.0.6 test_bc.metta                   (the same on CeTTa)

!(bind! &lib (new-space))
!(bind! &kb (new-space))
!(import! &self "bc.metta")
!(import! &self "levels.metta")
!(import! &lib "lib_0.metta")
!(import! &lib "lib_1.metta")
!(import! &lib "lib_2.metta")
!(import! &lib "lib_3.metta")
!(import! &lib "lib_4.metta")
!(import! &lib "lib_5.metta")
!(import! &lib "lib_6.metta")
!(import! &lib "lib_7.metta")
!(import! &lib "lib_order.metta")
!(bc:load &lib)

(= (test $name $got $want)
   (if (== $got $want) (Test $name pass) (Test $name FAIL got $got)))
(= (test-shape $name $got $want)
   (case (collapse (let $want $got ok)) ((() (Test $name FAIL got $got)) ($o (Test $name pass)))))
(= (first-proof $env $d $k $T)
   (let $f (bc:set-fuel 500) (first-proof1 $env $d $k $T)))
(= (first-proof1 $env $d $k $T)
   (collapse (once (let (: $p $G) (bc $env $d (fromNumber $k) (: $prf $T)) (bc:term $p)))))

;; A lemma is a rule whose binders are variables; applying it to an argument
;; is unification of the binder with the argument.
!(test-shape rule-of-andI
   (match &kb (Rule meg_and $c 37 andI $C $T) $T)
   (∀ (: $a Prop) (∀ (: $b Prop) (-> $a (-> $b (meg_and $a $b))))))

;; andI from its definition alone (the library before index 37), the same
;; λ-term as the library's own proof.
!(bc:set-target 37)
!(test andI-from-definitions
   (first-proof () 0 2 (∀ (: _b0 Prop) (∀ (: _b1 Prop) (-> _b0 (-> _b1 (meg_and _b0 _b1))))))
   ((λ (: _b0 Prop) (λ (: _b1 Prop) (λ (: _b2 _b0) (λ (: _b3 _b1) (λ (: _b4 Prop) (λ (: _b5 (-> _b0 (-> _b1 _b4))) (_b5 _b2 _b3)))))))))

;; Dependent application by unification: PowerE uses the axiom PowerEq at
;; _b0 _b1 through the projection node (iffEL A B pf).
!(bc:set-target 79)
!(test PowerE-by-projection
   (first-proof () 0 2 (∀ (: _b0 set) (∀ (: _b1 set) (-> (In _b1 (Power _b0)) (Subq _b1 _b0)))))
   ((λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 (In _b1 (Power _b0))) (iffEL (In _b1 (Power _b0)) (Subq _b1 _b0) (PowerEq _b0 _b1) _b2))))))

;; Rewriting with an eq hypothesis: the motive (λ x y. eq set _b0 x) is the
;; goal with the equation's sides abstracted (higher-order pattern).
!(bc:set-target 68)
!(test eq_i_tra-motive
   (first-proof () 0 2 (∀ (: _b0 set) (∀ (: _b1 set) (∀ (: _b2 set) (-> (eq set _b0 _b1) (-> (eq set _b1 _b2) (eq set _b0 _b2)))))))
   ((λ (: _b0 set) (λ (: _b1 set) (λ (: _b2 set) (λ (: _b3 (eq set _b0 _b1)) (λ (: _b4 (eq set _b1 _b2)) (_b4 (λ (: _b5 set) (λ (: _b6 set) (eq set _b0 _b5))) _b3))))))))

;; Eigenvariable condition: ∃x ∀y. x = y is not provable; without the
;; condition the witness x would be unified with the y introduced inside its
;; own scope, and eq's reflexivity would close the goal.
!(bc:set-target 1000)
!(test no-escape
   (first-proof () 0 3 (ex set (λ (: _b0 set) (∀ (: _b1 set) (eq set _b0 _b1)))))
   ())

;; α only: the binders of an unfolded goal may be renamed, not instantiated.
;; Without the check, PNo_downc_ref "proved" PNo_upc_ref: unfolding put the
;; ex binders of PNo_upc in variables, which unified with _b1 and _b3 and so
;; matched PNoLe's arguments in the opposite order.
!(bc:set-target 506)
!(test no-capture
   (first-proof () 0 1 (∀ (: _b0 (-> set (-> (-> set Prop) Prop))) (∀ (: _b1 set) (-> (ordinal _b1) (∀ (: _b3 (-> set Prop)) (-> (_b0 _b1 _b3) (PNo_upc _b0 _b1 _b3)))))))
   ())
