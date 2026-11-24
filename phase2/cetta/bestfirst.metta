;; Discrepancy search: the alternative to the depth-first `prove` of
;; controller.metta, chosen with prove.metta's 8th argument (bf).
;;
;; Depth-first search undoes a wrong early choice only after trying
;; everything below it, so one bad branch can use the whole budget. The
;; controller's candidate order (hints and goal-relevant steps first) is
;; usually right, so here a path's cost is the number of times it departs
;; from that order: following a state's first remaining candidate costs 0,
;; and each candidate passed over adds 1. The cheapest open entry is always
;; continued, deeper first among equals. The search therefore follows the
;; top-ranked path to any depth (like depth-first), then every path with one
;; departure, then two, ... (limited discrepancy search, Harvey and Ginsberg
;; 1995), so one wrong early choice is undone after a few retries.
;;
;; Steps that lose nothing (introducing a binder, unpacking "A and B" /
;; "there is an x") are free. Candidates are expanded lazily: an entry
;; (Cands ...) holds a state's remaining candidates; popping it tries only the
;; first and puts the rest back one departure later, so a step is spent only
;; when a tactic is actually run.
;;
;; Frontier: one stack per cost level f, so a push or a pop touches one atom
;; and nothing is collected or sorted (the earlier sorted frontier re-read
;; every entry each step). Last in, first out within a level gives "deeper
;; first among equals".
;;   (BFTop f n)          level f holds entries 1..n
;;   (BFE f i entry)      entry = (State st d ()) or (Cands st d (tactic ...))
;;   (P2 bfmin f)         no entry below level f

(= (bf:top $f)
   (let $n (collapse (match &self (BFTop $f $x) $x))
     (if (== $n ()) 0 (car-atom $n))))

(= (bf:set-top $f $n)
   (let $o (collapse (match &self (BFTop $f $x) (BFTop $f $x)))
     (let $r (map-atom $o $a (remove-atom &self $a))
       (let $nv $n (add-atom &self (BFTop $f $nv))))))

(= (bf:push $f $g $kind $st $d $p)
   (let* (($fv $f) ($dv $d)
          ($n (+ (bf:top $fv) 1))
          ($a (add-atom &self (BFE $fv $n ($kind $st $dv $p))))
          ($t (bf:set-top $fv $n)))
     (if (< $fv (p2:get bfmin)) (p2:set bfmin $fv) done)))

(= (bf:push-state $f $g $st $d) (bf:push $f $g State $st $d ()))

;; The top entry of the lowest non-empty level as (BF f 0 kind st d p), or None.
(= (bf:pop) (bf:pop-from (p2:get bfmin)))
(= (bf:pop-from $f)
   (if (> $f (p2:get bfmax)) None
     (let $n (bf:top $f)
       (if (== $n 0)
           (let $s (p2:set bfmin (+ $f 1)) (bf:pop-from (+ $f 1)))
           (let $e (match &self (BFE $f $n $x) $x)
             (let* (($r (remove-atom &self (BFE $f $n $e)))
                    ($t (bf:set-top $f (- $n 1))))
               (case $e (((State $st $d $p) (BF $f 0 State $st $d $p))
                         ((Cands $st $d $p) (BF $f 0 Cands $st $d $p))))))))))

(= (bf:clear)
   (let* (($es (collapse (match &self (BFE $f $i $x) (BFE $f $i $x))))
          ($r (map-atom $es $a (remove-atom &self $a)))
          ($ts (collapse (match &self (BFTop $f $n) (BFTop $f $n))))
          ($q (map-atom $ts $a (remove-atom &self $a)))
          ($m (p2:set bfmin 0)))
     done))

;; The tactics on the path root -> st.
(= (bf:script $root $st) (bf:script-acc $root $st ()))
(= (bf:script-acc $root $st $acc)
   (if (== $st $root) $acc
     (let* (($p (match &self (P2Parent $st $p) $p))
            ($t (match &self (P2Via $st $t) $t)))
       (bf:script-acc $root $p (cons-atom $t $acc)))))

;; Entry point: a script closing every goal of $root, or Fail.
(= (bf-prove $root $depth)
   (let* (($c (bf:clear))
          ($m (p2:set bfmax (p2:number (p2:arg 8 "1000"))))
          ($a (bf:push-state 0 0 $root $depth)))
     (bf:loop $root)))

(= (bf:loop $root)
   (if (not (== (p2:get aborted) none))
       (let $c (bf:clear) Fail)
       (let $e (bf:pop)
         (case $e
           ((None Fail)
            ((BF $f1 $ng1 State $st1 $d1 $p1)
             (case (lean-observe $st1)
               ((Done (let $c (bf:clear) (bf:script $root $st1)))
                (Loop (bf:loop $root))
                ((Goal $goal) (let* (($g1 (- 0 $ng1)) ($x (bf:expand $f1 $g1 $st1 $d1 $goal))) (bf:loop $root))))))
            ((BF $f2 $ng2 Cands $st2 $d2 $tacs)
             (let* (($g2 (- 0 $ng2)) ($x (bf:try-first $f2 $g2 $st2 $d2 $tacs))) (bf:loop $root))))))))

;; A state just observed with an open goal.
(= (bf:expand $f $g $st $d $goal)
   (if (is-binder $goal)
       (let* (($i (bf:free $f $g $st $d (intro-tactic $st)))
              ($hs (if (== $d 0) () (hint-split-steps $goal))))
         (bf:push-cands $f $g $st $d $hs))
       (let* (($us (unpack-steps $st))
              ($u (if (== $us ()) done (bf:free $f $g $st $d (car-atom $us))))
              ($cs (if (== $d 0) () (candidates $st $goal))))
         (bf:push-cands $f $g $st $d $cs))))

;; A step that loses nothing: its result costs the same as $st.
(= (bf:free $f $g $st $d $tac)
   (let $n (lean-try $st $tac)
     (if (== $n Fail) done (let $g1 (+ $g 1) (bf:push-state $f $g1 $n $d)))))

(= (bf:push-cands $f $g $st $d $tacs)
   (if (== $tacs ()) done
     (let $ng (- 0 $g) (bf:push $f $ng Cands $st $d $tacs))))

;; Try the first remaining candidate of $st. The others wait one departure
;; more if it applied (taking one of them departs from the ranking), at the
;; same cost if it failed (nothing was passed over).
(= (bf:try-first $f $g $st $d $tacs)
   (let* (($t (car-atom $tacs))
          ($rest (cdr-atom $tacs))
          ($ng (- 0 $g))
          ($g1 (+ $g 1))
          ($d1 (- $d 1))
          ($n (lean-try $st $t))
          ($f1 (if (== $n Fail) $f (+ $f 1)))
          ($r (if (== $rest ()) done (bf:push $f1 $ng Cands $st $d $rest))))
     (if (== $n Fail) done (bf:push-state $f $g1 $n $d1))))
