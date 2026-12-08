;; Prove library theorems with the backward chainer, each from the library
;; before it, with a budget of goals (fuel) per theorem.  One line each:
;;   (Result name proved depth goals term)
;;   (Result name failed depth goals ())    depth bound reached
;;   (Result name fuel depth goals ())      budget used up
;;
;;   !(prove-all (name ...) maxdepth fuel)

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

;; The goal, η-contracted like the rules (bc:eta).
(= (statement $name) (match &lib (= $name $P) (match &lib (: $P $T) (bc:eta $T))))
(= (index $name) (match &lib (Order $i $name $k) $i))

;; Iterative deepening: the first closed proof at the smallest depth.
(= (search $T $d $max)
   (if (> $d $max) (failed $max ())
     (case (collapse (once (let* (($root (bc:set-root-k (fromNumber $d)))
                                  ((: $p $T2) (bc () 0 (fromNumber $d) (: $prf $T))) ($t (bc:term $p)))
                             (if (== (bc:closed? $t) True) $t (empty)))))
       ((() (if (== (bc:fuel) 0) (fuel $d ()) (search $T (+ $d 1) $max)))
        (($p) (proved $d $p))))))

(= (prove $name $max $fuel)
   (let* (($t (bc:set-target (index $name)))
          ($f (bc:set-fuel $fuel))
          (($status $d $p) (search (statement $name) 1 $max))
          ($used (- $fuel (bc:fuel))))
     (Result $name $status $d $used $p)))

(= (prove-all $names $max $fuel)
   (if (== $names ()) done
     (let $r (println! (prove (car-atom $names) $max $fuel))
       (prove-all (cdr-atom $names) $max $fuel))))

;; With hints: (Hints name (h1 h2 ...)) atoms in &lib (hints_auto.metta, from
;; hints_all.metta); a theorem without a hint list is proved without hints.
(= (prove-hinted $name $max $fuel)
   (let $set (case (collapse (match &lib (Hints $name $l) $l))
               ((($l) (bc:set-hints $l)) ($o (bc:hints-off))))
     (prove $name $max $fuel)))
(= (prove-all-hinted $names $max $fuel)
   (if (== $names ()) done
     (let $r (println! (prove-hinted (car-atom $names) $max $fuel))
       (prove-all-hinted (cdr-atom $names) $max $fuel))))

;; Prove a given statement (not a library theorem's), with the library before
;; index $i: (HoleResult tag status depth goals term).  Used by
;; ../analogy/holes.py for the holes left by transfer + repair.
(= (prove-stmt $tag $i $T $max $fuel)
   (let* (($t (bc:set-target $i))
          ($f (bc:set-fuel $fuel))
          (($status $d $p) (search (bc:eta $T) 1 $max))
          ($used (- $fuel (bc:fuel))))
     (HoleResult $tag $status $d $used $p)))
(= (prove-stmt-hinted $tag $i $T $max $fuel $hname)
   (let $set (case (collapse (match &lib (Hints $hname $l) $l))
               ((($l) (bc:set-hints $l)) ($o (bc:hints-off))))
     (prove-stmt $tag $i $T $max $fuel)))

;; Hint widening: the first $s hints of the list for each $s in $sizes (0 =
;; all), each with the full budget, until one proves the theorem.  Ranked
;; hints (best first) let a short list reach depths a long one can't.
(= (bc:take $n $l)
   (if (== $n 0) $l
     (if (== $l ()) ()
       (let $t (bc:take (- $n 1) (cdr-atom $l)) (cons-atom (car-atom $l) $t)))))
(= (prove-widen $name $max $fuel $sizes)
   (case (collapse (match &lib (Hints $name $l) $l))
     ((($l) (prove-widen-list $name $max $fuel $sizes $l))
      ($o (let $off (bc:hints-off) (prove $name $max $fuel))))))
(= (prove-widen-list $name $max $fuel $sizes $l)
   (let* (($s (car-atom $sizes)) ($rest (cdr-atom $sizes))
          ($set (bc:set-hints (bc:take $s $l)))
          ((Result $n $status $d $used $p) (prove $name $max $fuel)))
     (if (or (== $status proved) (== $rest ())) (Result $n $status $d $used $p)
       (if (and (> $s 0) (>= $s (size-atom $l))) (Result $n $status $d $used $p)
         (prove-widen-list $name $max $fuel $rest $l)))))
(= (prove-all-widen $names $max $fuel $sizes)
   (if (== $names ()) done
     (let $r (println! (prove-widen (car-atom $names) $max $fuel $sizes))
       (prove-all-widen (cdr-atom $names) $max $fuel $sizes))))
