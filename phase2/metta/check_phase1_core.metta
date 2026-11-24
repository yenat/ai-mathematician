;; Check one Phase 1 proof that uses Lean's own logic, in MeTTa
;; (phase1_core/<goal>.metta, from phase1_core_export.py).
;;
;;   cetta --lang petta@1.0.6 check_phase1_core.metta <goal>
;;
;; 1. the library before the theorem is loaded (so the proof can cite
;;    nothing proved after it);
;; 2. the Lean declarations the proof uses are added in order: core theorems,
;;    inductive types, constructors and recursors as assumptions (Ax), with
;;    their statements; definitions (Def) and the Bridge / auxiliary lemmas
;;    (Thm) are checked before they are added;
;;    recursors come with their computation rules (iota), so proofs by
;;    computation (Lean-auto's reflection in the duper proofs) reduce;
;; 3. the proof is checked against the library's own statement of the theorem.
;; Prints (P1CORE goal Accepted) or (P1CORE goal Rejected where why).

!(import! &self "/home/yenat/ai-mathematician/phase2/metta/tactics.metta")
!(bind! &p1 (new-space))
!(import! &lib "/home/yenat/ai-mathematician/phase2/metta/meglib.metta")

;; Definitions of Lean's are unfolded after the library's (larger height).
(= (p1c:height $k) (+ 100000 $k))

(= (p1c:decl $k $rec)
   (case $rec
     (((Ax $n $T)
       (let* (($t (mk:db $T 0)) ($s (mk:sort-of () $t)))
         (if (mk:bad? $s) (Bad $n $s) (let $_ (add-atom &kb (Ty $n $t)) Ok))))
      ((Def $n $V $T)
       (let* (($t (mk:db $T 0)) ($v (mk:db $V 0)) ($s (mk:sort-of () $t)))
         (if (mk:bad? $s) (Bad $n $s)
           (let $u (mk:infer () $v)
             (if (and (not (mk:bad? $u)) (mk:conv $u $t))
                 (p1c:add-def $n $v $t $k)
                 ;; A Lean-core definition by structural recursion (Nat.ble)
                 ;; needs recursor computation, which this kernel does not
                 ;; do: added with its body, but counted as assumed, like
                 ;; the core theorems. Never for the library or Bridge.
                 (if (p1c:core? $n)
                     (let $a (add-atom &kb (Assumed $n)) (p1c:add-def $n $v $t $k))
                     (Bad $n (if (mk:bad? $u) $u body-type-mismatch))))))))
      ((Thm $n $Pf $T)
       (let* (($t (mk:db $T 0)) ($p (mk:db $Pf 0)) ($s (mk:sort-of () $t)))
         (if (mk:bad? $s) (Bad $n $s)
           (let $u (mk:infer () $p)
             (if (mk:bad? $u) (Bad $n $u)
               (if (mk:conv $u $t)
                   (let $_ (add-atom &kb (Ty $n $t)) Ok)
                   (Bad $n (proof proves something else)))))))))))

(= (p1c:add-def $n $v $t $k)
   (let* (($_ (add-atom &kb (Ty $n $t))) ($h (p1c:height $k)) ($_2 (add-atom &kb (Df $n $v $h)))) Ok))
(= (p1c:core? $n)
   (let $x (str:symbol->string $n)
     (and (str:starts-with $x "L.") (not (str:starts-with $x "L.Megalodon.")))))

;; Declarations 0, 1, 2 ... in order; stops at the first failure.
(= (p1c:decls $k)
   (case (collapse (match &p1 (P1Decl $k $r) $r))
     ((() Ok)
      (($r) (let $res (p1c:decl $k $r) (if (== $res Ok) (p1c:decls (+ $k 1)) $res))))))

(= (p1c:check $goal)
   (case (collapse (match &lib (MkIndexed $i (MkTheorem $goal $p $t)) ($i $t)))
     (((($i $T)) (p1c:check-at $goal $i $T))
      ($none (Rejected not-a-library-theorem)))))

(= (p1c:check-at $goal $i $T)
     (let* (($n (mk:load-kb $i))
            ($pi (add-atom &kb (ProofIrrelevance)))
            ($dbg (if (== (ck:arg 1 "") "debug") (add-atom &kb (Debug)) done))
            ($structs (collapse (match &p1 (P1Struct $s $c $np) (add-atom &kb (St $s $c $np)))))
            ($recs (collapse (match &p1 (P1Rec $r $np $nm $nmin $nidx) (add-atom &kb (Rc $r $np $nm $nmin $nidx)))))
            ($rules (collapse (match &p1 (P1RecRule $r2 $c2 $nf $rhs)
                       (let $t (mk:db $rhs 0) (add-atom &kb (RR $r2 $c2 $nf $t))))))
            ($d (p1c:decls 0)))
       (if (not (== $d Ok)) (Rejected in-declarations $d)
         (let $term (match &p1 (P1Proof $goal $pf) $pf)
           (let $u (mk:infer () (mk:db $term 0))
             (if (mk:bad? $u) (Rejected in-proof $u)
               (if (mk:conv $u (mk:db $T 0)) Accepted (Rejected in-proof (proves something else)))))))))

!(let* (($goal (ck:arg 0 "iff_refl"))
        ($file (str:concat (str:concat "/home/yenat/ai-mathematician/phase2/metta/phase1_core/" $goal) ".metta"))
        ($loaded (import! &p1 $file)))
   (let $r (p1c:check (str:string->symbol $goal))
     (println! (P1CORE $goal $r (assumed-definitions (collapse (match &kb (Assumed $n) $n)))))))
