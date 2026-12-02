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

(= (statement $name) (match &lib (= $name $P) (match &lib (: $P $T) $T)))
(= (index $name) (match &lib (Order $i $name $k) $i))

;; Iterative deepening: the first closed proof at the smallest depth.
(= (search $T $d $max)
   (if (> $d $max) (failed $max ())
     (case (collapse (once (let* (((: $p $T2) (bc () 0 (fromNumber $d) (: $prf $T))) ($t (bc:term $p)))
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
