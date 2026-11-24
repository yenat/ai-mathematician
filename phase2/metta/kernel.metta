;; The MeTTa kernel: Lean's type theory, as the library uses it, in MeTTa.
;; Imported by check.metta (checks the library) and tactics.metta (builds
;; and checks proofs found by the prover).
;;
;; The logic is the fragment of Lean's type theory the library uses:
;; sorts Prop : Type : Type1, dependent functions (∀ / →), λ, application,
;; definitions, let.  Two types are compared up to β, η, let and unfolding of
;; definitions (lazily, later definitions first, as Lean does).
;;
;; Terms are read into de Bruijn form, where a variable is its distance to its
;; binder, because MeTTa's $x has no scope and cannot be a binder:
;;   (V i) variable   (C name) constant   (S k) sort, Prop = (S 0)
;;   (A f a) application   (L T b) λ   (P T b) ∀ or →   (Let T v b)
;;   (Pj s i e) field i of e, whose type is the structure s (Lean's proj;
;;   only in Phase 1 proofs: And.left is (proj L.And 0 h))
;; Sorts: Prop (S 0), Type / meg_Type (S 1), Sort_k (S k).
;; Phase 1 proofs also bring recursors with their computation rules
;;   (Rc rec nparams nmotives nminors nindices)  (RR rec ctor nfields rhs)
;; (iota: a recursor applied to a constructor computes), and numerals
;; L._natlit@n : L.Nat, which a recursor sees as L.Nat.succ of n-1. As in
;; Lean's kernel, Nat.add, sub, mul, div, mod, pow, gcd, beq, ble and succ
;; compute directly on numerals (mk:natop), not by unfolding.
;; The export names a binder at depth d `_bd`, so a use of `_bn` at depth d
;; is (V (d-1-n)).

!(import! &self str)
!(import! &self system)
!(bind! &lib (new-space))
!(bind! &kb (new-space))

(= (ck:arg $i $default)
   (if (> (system:argc) $i)
       (let $a (system:arg $i) (if (== (get-metatype $a) Symbol) (str:symbol->string $a) $a))
       $default))

;; ------------------------------------------------------------ reading terms

(= (ck:bound? $s) (str:starts-with (str:symbol->string $s) "_b"))
(= (ck:level $s) (str:string->number (car-atom (cdr-atom (str:split "_b" (str:symbol->string $s))))))

(= (mk:db $t $d)
   (case (get-metatype $t)
     ((Symbol (mk:db-sym $t $d))
      (Expression (mk:db-expr $t $d))
      ($other (Bad (cannot read $t))))))

(= (mk:db-sym $t $d)
   (if (== $t Prop) (S 0)
     (if (or (== $t Type) (== $t meg_Type)) (S 1)
       (if (ck:bound? $t) (V (- (- $d 1) (ck:level $t)))
         (if (str:starts-with (str:symbol->string $t) "Sort_")
             (S (str:string->number (car-atom (cdr-atom (str:split "Sort_" (str:symbol->string $t))))))
             (C $t))))))

(= (mk:db-expr $t $d)
   (case $t
     (((λ ($x $T) $b) (L (mk:db $T $d) (mk:db $b (+ $d 1))))
      ((∀ ($x $T) $b) (P (mk:db $T $d) (mk:db $b (+ $d 1))))
      ((→ $a $b) (P (mk:db $a $d) (mk:db $b (+ $d 1))))
      ((letin ($x $T $v) $b) (Let (mk:db $T $d) (mk:db $v $d) (mk:db $b (+ $d 1))))
      ((proj $s $i $b) (Pj $s $i (mk:db $b $d)))
      ($app (foldl-atom (cdr-atom $app) (mk:db (car-atom $app) $d) $f $x (A $f (mk:db $x $d)))))))

;; --------------------------------------------------- shifting and substitution

;; (M m d) is tactics.metta's metavariable m seen under d binders; it never
;; occurs in library terms.
(= (mk:shift $k $c $t)
   (case $t
     (((V $i) (if (< $i $c) (V $i) (V (+ $i $k))))
      ((M $m $d) (M $m (+ $d $k)))
      ((A $f $a) (A (mk:shift $k $c $f) (mk:shift $k $c $a)))
      ((L $T $b) (L (mk:shift $k $c $T) (mk:shift $k (+ $c 1) $b)))
      ((P $T $b) (P (mk:shift $k $c $T) (mk:shift $k (+ $c 1) $b)))
      ((Let $T $v $b) (Let (mk:shift $k $c $T) (mk:shift $k $c $v) (mk:shift $k (+ $c 1) $b)))
      ((Pj $s $i $e) (Pj $s $i (mk:shift $k $c $e)))
      ($other $t))))

;; (mk:subst j s t): t with variable j replaced by s, and the binder removed.
(= (mk:subst $j $s $t)
   (case $t
     (((V $i) (if (== $i $j) $s (if (> $i $j) (V (- $i 1)) (V $i))))
      ((M $m $d) (if (< $j $d) (M $m (- $d 1)) (M $m $d)))
      ((A $f $a) (A (mk:subst $j $s $f) (mk:subst $j $s $a)))
      ((L $T $b) (L (mk:subst $j $s $T) (mk:subst (+ $j 1) (mk:shift 1 0 $s) $b)))
      ((P $T $b) (P (mk:subst $j $s $T) (mk:subst (+ $j 1) (mk:shift 1 0 $s) $b)))
      ((Let $T $v $b) (Let (mk:subst $j $s $T) (mk:subst $j $s $v) (mk:subst (+ $j 1) (mk:shift 1 0 $s) $b)))
      ((Pj $st $i $e) (Pj $st $i (mk:subst $j $s $e)))
      ($other $t))))

(= (mk:inst $b $a) (mk:subst 0 $a $b))

;; ----------------------------------------------------------- reduction

;; β and let at the head, no unfolding.
(= (mk:whnf-core $t)
   (case $t
     (((A $f $a)
       (let $g (mk:whnf-core $f)
         (case $g (((L $T $b) (mk:whnf-core (mk:inst $b $a)))
                   ($o (mk:iota (A $g $a)))))))
      ((Let $T $v $b) (mk:whnf-core (mk:inst $b $v)))
      ((Pj $s $i $e) (mk:proj-reduce $s $i $e))
      ($other $t))))

;; (Pj s i e) is field i of e once e reduces to the constructor of s
;; applied to the parameters and the fields.
;; (St inst ctor nparams): structure inst (s, or s at universe levels:
;; L.Subtype@1) has constructor ctor at the same levels.
(= (mk:same-struct $s $inst)
   (or (== $s $inst)
       (str:starts-with (str:symbol->string $inst) (str:concat (str:symbol->string $s) "@"))))
(= (mk:proj-reduce $s $i $e)
   (let $w (mk:whnf $e)
     (let ($h $as) (mk:spine $w ())
       (case $h
         (((C $cn)
           (case (collapse (match &kb (St $inst $cn $np) ($inst $np)))
             (((($inst $np))
               (if (and (mk:same-struct $s $inst) (> (size-atom $as) (+ $np $i)))
                   (mk:whnf-core (mk:nth (+ $np $i) $as))
                   (Pj $s $i $w)))
              ($o (Pj $s $i $w)))))
          ($o (Pj $s $i $w)))))))

(= (mk:def-of $n) (collapse (match &kb (Df $n $b $h) ($b $h))))

;; Height of the definition at the head of t's spine, or -1.
(= (mk:height $t)
   (case $t
     (((C $n) (case (mk:def-of $n) (((($b $h)) $h) ($o -1))))
      ((A $f $a) (mk:height $f))
      ($other -1))))

;; t with the definition at its head unfolded (only called when height >= 0).
(= (mk:unfold $t)
   (case $t
     (((C $n) (let (($b $h)) (mk:def-of $n) $b))
      ((A $f $a) (A (mk:unfold $f) $a)))))

(= (mk:whnf $t)
   (let $u (mk:whnf-core $t)
     (if (>= (mk:height $u) 0) (mk:whnf (mk:unfold $u)) $u)))

;; ---------------------------------------------------------- conversion

(= (mk:conv $a $b) (mk:cv noctx $a $b))

;; ctx: the types of the variables of a and b, newest first, or noctx.
(= (mk:cv $ctx $a $b)
   (if (== $a $b) true
     (let* (($x (mk:whnf-core $a)) ($y (mk:whnf-core $b)))
       (if (== $x $y) true
         (if (mk:conv-struct $ctx $x $y) true
           (if (mk:conv-delta $ctx $x $y) true
             (if (mk:eta-struct $ctx $x $y) true
               (if (mk:eta-struct $ctx $y $x) true (mk:proof-irrel $ctx $x $y)))))))))

(= (mk:under $ctx $T) (if (== $ctx noctx) noctx (cons-atom $T $ctx)))

(= (mk:conv-struct $ctx $x $y)
   (case ($x $y)
     ((((P $T1 $B1) (P $T2 $B2)) (if (mk:cv $ctx $T1 $T2) (mk:cv (mk:under $ctx $T1) $B1 $B2) false))
      (((L $T1 $B1) (L $T2 $B2)) (if (mk:cv $ctx $T1 $T2) (mk:cv (mk:under $ctx $T1) $B1 $B2) false))
      ;; Applications agree argument by argument only when they have the
      ;; same head and as many arguments; otherwise unfold (mk:conv-delta), so
      ;; (Pi_nat f 0) against (nat_primrec ... 0) unfolds Pi_nat, not
      ;; everything under nat_primrec.
      (((A $f1 $a1) (A $f2 $a2))
       (let* ((($h1 $as1) (mk:spine $x ())) (($h2 $as2) (mk:spine $y ())))
         (if (and (== $h1 $h2) (== (size-atom $as1) (size-atom $as2)))
             (mk:conv-args $ctx $as1 $as2)
             false)))
      (((Pj $s1 $i1 $e1) (Pj $s2 $i2 $e2)) (if (and (== $s1 $s2) (== $i1 $i2)) (mk:cv $ctx $e1 $e2) false))
      (((C $n1) (C $n2)) (if (or (and (mk:natlit? $n1) (== $n2 L.Nat.zero)) (and (mk:natlit? $n2) (== $n1 L.Nat.zero)))
                             (== (mk:nat-val $x) (mk:nat-val $y)) false))
      (((C $n1) (A (C L.Nat.succ) $e2)) (if (mk:natlit? $n1) (mk:cv $ctx (mk:nat-ctor $x) $y) false))
      (((A (C L.Nat.succ) $e1) (C $n2)) (if (mk:natlit? $n2) (mk:cv $ctx $x (mk:nat-ctor $y)) false))
      (((L $T $B) $o) (mk:conv-eta $ctx $T $B $o))
      (($o (L $T $B)) (mk:conv-eta $ctx $T $B $o))
      ($other false))))

;; (mk:spine (A (A h a) b) ()) is (h (a b)).
(= (mk:spine $t $args)
   (case $t (((A $f $a) (mk:spine $f (cons-atom $a $args))) ($o ($t $args)))))

(= (mk:conv-args $ctx $as $bs)
   (if (== $as ()) true
     (if (mk:cv $ctx (car-atom $as) (car-atom $bs)) (mk:conv-args $ctx (cdr-atom $as) (cdr-atom $bs)) false)))

;; η: (λ x. f x) is f.
(= (mk:conv-eta $ctx $T $body $other)
   (case $other
     (((L $T2 $B2) false)
      ($o (mk:cv (mk:under $ctx $T) $body (A (mk:shift 1 0 $o) (V 0)))))))

(= (mk:conv-delta $ctx $x $y)
   (let* (($hx (mk:height $x)) ($hy (mk:height $y)))
     (if (and (>= $hx 0) (>= $hx $hy)) (mk:cv $ctx (mk:unfold $x) $y)
       (if (>= $hy 0) (mk:cv $ctx $x (mk:unfold $y)) false))))

;; Proof irrelevance: x and y are proofs of convertible propositions.
(= (mk:proof-irrel $ctx $x $y)
   (if (or (== $ctx noctx) (== (collapse (match &kb (ProofIrrelevance) on)) ())) false
     (let $A (mk:infer $ctx $x)
       (if (mk:bad? $A) false
         (let $k (mk:sort-of $ctx $A)
           (if (not (== $k 0)) false
             (let $B (mk:infer $ctx $y)
               (if (mk:bad? $B) false (mk:cv $ctx $A $B)))))))))

;; -------------------------------------------------------------- typing

(= (mk:nth $i $ctx) (if (== $i 0) (car-atom $ctx) (mk:nth (- $i 1) (cdr-atom $ctx))))

(= (mk:const-type $n)
   (case (collapse (match &kb (Ty $n $t) $t))
     ((($t) $t)
      ($o (if (mk:natlit? $n) (C L.Nat)
            (if (or (== $n L.Bool.true) (== $n L.Bool.false)) (C L.Bool) (Bad (unknown constant $n))))))))

(= (mk:bad? $t) (case $t (((Bad $r) true) ($o false))))

;; The sort of a type, as a number (Prop = 0), or Bad.
(= (mk:sort-of $ctx $T)
   (let $s (mk:infer $ctx $T)
     (if (mk:bad? $s) $s
       (case (mk:whnf $s) (((S $k) $k) ($o (Bad (not-a-type $T))))))))

(= (mk:infer $ctx $t)
   (case $t
     (((V $i) (mk:shift (+ $i 1) 0 (mk:nth $i $ctx)))
      ((C $n) (mk:const-type $n))
      ((S $k) (S (+ $k 1)))
      ((P $T $b)
       (let $k1 (mk:sort-of $ctx $T)
         (if (mk:bad? $k1) $k1
           (let $k2 (mk:sort-of (cons-atom $T $ctx) $b)
             (if (mk:bad? $k2) $k2
               (S (if (== $k2 0) 0 (if (> $k1 $k2) $k1 $k2))))))))
      ((L $T $b)
       (let $k (mk:sort-of $ctx $T)
         (if (mk:bad? $k) $k
           (let $B (mk:infer (cons-atom $T $ctx) $b)
             (if (mk:bad? $B) $B (P $T $B))))))
      ((A $f $a)
       (let $F (mk:infer $ctx $f)
         (if (mk:bad? $F) $F
           (case (mk:whnf $F)
             (((P $T $B)
               (let $U (mk:infer $ctx $a)
                 (if (mk:bad? $U) $U
                   (if (mk:cv $ctx $U $T) (mk:inst $B $a) (mk:mismatch $ctx $t $U $T)))))
              ($o (Bad (not-a-function $f))))))))
      ((Pj $s $i $e) (mk:infer-proj $ctx $s $i $e))
      ((Let $T $v $b)
       (let $U (mk:infer $ctx $v)
         (if (mk:bad? $U) $U
           (if (mk:cv $ctx $U $T) (mk:infer $ctx (mk:inst $b $v)) (Bad (let mismatch $t))))))
      ($other (Bad $other)))))


;; The type of field i of e : s params: the constructor's type, applied to
;; the parameters, with the earlier fields j < i taken as (Pj s j e).
(= (mk:infer-proj $ctx $s $i $e)
   (let $E (mk:infer $ctx $e)
     (if (mk:bad? $E) $E
       (let ($h $ps) (mk:spine (mk:whnf $E) ())
         (case $h
           (((C $inst)
             (case (collapse (match &kb (St $inst $c $np) ($c $np)))
               (((($c $np))
                 (if (and (mk:same-struct $s $inst) (== (size-atom $ps) $np))
                     (mk:field-type (mk:apply-pis (mk:const-type $c) $ps) $s 0 $i $e)
                     (Bad (projection of a non-structure $e))))
                ($o (Bad (unknown structure $s))))))
            ($o (Bad (projection of a non-structure $e)))))))))
(= (mk:apply-pis $T $as)
   (if (== $as ()) $T
     (case (mk:whnf $T)
       (((P $A $B) (mk:apply-pis (mk:inst $B (car-atom $as)) (cdr-atom $as)))
        ($o (Bad (too many parameters)))))))
(= (mk:field-type $T $s $j $i $e)
   (case (mk:whnf $T)
     (((P $A $B) (if (== $j $i) $A (mk:field-type (mk:inst $B (Pj $s $j $e)) $s (+ $j 1) $i $e)))
      ($o (Bad (no field $i of $s))))))

;; ------------------------------------------------- recursors (Phase 1 only)

;; t, or what it computes to when its head is a recursor with enough
;; arguments whose major premise reduces to a constructor (or a numeral).
(= (mk:iota $t)
   (let ($h $as) (mk:spine $t ())
     (case $h
       (((C $r) (mk:iota-or-natop $t $r $as))
        ($o $t)))))

(= (mk:iota-or-natop $t $r $as)
   (let $op (mk:natop-name $r)
     (if (and (not (== $op none)) (== (size-atom $as) (mk:natop-arity $op)))
         (mk:natop $t $op $as)
         (mk:iota-rec $t $r $as))))

(= (mk:iota-rec $t $r $as)
   (case (collapse (match &kb (Rc $r $np $nm $nmin $nidx) ($np $nm $nmin $nidx)))
     (((($np $nm $nmin $nidx))
       (let $mj (+ (+ $np $nm) (+ $nmin $nidx))
         (if (> (size-atom $as) $mj)
             (mk:iota-major $t $r $as (+ (+ $np $nm) $nmin) $mj (mk:whnf (mk:nth $mj $as)))
             $t)))
      ($o $t))))

;; Numeral arithmetic, as Lean's kernel does it (GMP there, MeTTa numbers here).
(= (mk:natop-name $n)
   (case $n
     ((L.Nat.add add) (L.Nat.sub sub) (L.Nat.mul mul) (L.Nat.div div) (L.Nat.mod mod)
      (L.Nat.pow pow) (L.Nat.gcd gcd) (L.Nat.beq beq) (L.Nat.ble ble) (L.Nat.succ succ)
      (L.Nat.land land) (L.Nat.lor lor) (L.Nat.xor xor) (L.Nat.shiftLeft shl)
      (L.Nat.shiftRight shr) (L.Nat.log2 log2)
      ($o none))))
(= (mk:natop-arity $op) (if (or (== $op succ) (== $op log2)) 1 2))

;; The value of a numeral, zero or succ-form, or none.
(= (mk:nat-val $t)
   (let $w (mk:whnf $t)
     (case $w
       (((C $n) (if (mk:natlit? $n) (mk:natlit-val $n) (if (== $n L.Nat.zero) 0 none)))
        ((A (C L.Nat.succ) $x) (let $v (mk:nat-val $x) (if (== $v none) none (+ $v 1))))
        ($o none)))))

(= (mk:natop $t $op $as)
   (let $a (mk:nat-val (car-atom $as))
     (if (== $a none) $t
       (if (== $op succ) (mk:natlit (+ $a 1))
        (if (== $op log2) (mk:natlit (mk:ilog2 $a 0))
         (let $b (mk:nat-val (car-atom (cdr-atom $as)))
           (if (== $b none) $t (mk:natop2 $op $a $b))))))))

(= (mk:bool $x) (if $x (C L.Bool.true) (C L.Bool.false)))
(= (mk:natop2 $op $a $b)
   (case $op
     ((add (mk:natlit (+ $a $b)))
      (sub (mk:natlit (if (> $a $b) (- $a $b) 0)))
      (mul (mk:natlit (* $a $b)))
      (div (mk:natlit (if (== $b 0) 0 (/ (- $a (% $a $b)) $b))))
      (mod (mk:natlit (if (== $b 0) $a (% $a $b))))
      (pow (mk:natlit (mk:ipow $a $b 1)))
      (gcd (mk:natlit (mk:igcd $a $b)))
      (land (mk:natlit (mk:ibit $a $b and)))
      (lor (mk:natlit (mk:ibit $a $b or)))
      (xor (mk:natlit (mk:ibit $a $b xor)))
      (shl (mk:natlit (* $a (mk:ipow 2 $b 1))))
      (shr (mk:natlit (mk:idiv $a (mk:ipow 2 $b 1))))
      (beq (mk:bool (== $a $b)))
      (ble (mk:bool (<= $a $b))))))
(= (mk:ipow $a $b $acc) (if (== $b 0) $acc (mk:ipow $a (- $b 1) (* $acc $a))))
(= (mk:igcd $a $b) (if (== $b 0) $a (mk:igcd $b (% $a $b))))

(= (mk:iota-major $t $r $as $pre $mj $major)
   (let ($ch $cas) (mk:spine (mk:nat-ctor $major) ())
     (case $ch
       (((C $c)
         (case (let $cb (mk:base-name $c) (collapse (match &kb (RR $r $cb $nf $rhs) ($nf $rhs))))
           (((($nf $rhs))
             ;; rhs params motives minors fields, then the arguments after the major
             (let* (($fields (mk:drop (- (size-atom $cas) $nf) $cas))
                    ($head (mk:apply-all (mk:apply-all $rhs (mk:take $pre $as)) $fields)))
               (mk:whnf-core (mk:apply-all $head (mk:drop (+ $mj 1) $as)))))
            ($o $t))))
        ($o $t)))))

;; A numeral as a constructor: 0 is L.Nat.zero, n+1 is L.Nat.succ n.
(= (mk:natlit? $n) (str:starts-with (str:symbol->string $n) "L._natlit@"))
(= (mk:natlit-val $n) (str:string->number (car-atom (cdr-atom (str:split "@" (str:symbol->string $n))))))
(= (mk:natlit $k) (C (str:string->symbol (str:concat "L._natlit@" (str:number->string $k)))))
(= (mk:nat-ctor $t)
   (case $t
     (((C $n)
       (if (mk:natlit? $n)
           (let $k (mk:natlit-val $n)
             (if (== $k 0) (C L.Nat.zero) (A (C L.Nat.succ) (mk:natlit (- $k 1)))))
           $t))
      ($o $t))))

(= (mk:apply-all $f $as)
   (if (== $as ()) $f (mk:apply-all (A $f (car-atom $as)) (cdr-atom $as))))
(= (mk:take $k $l) (if (or (== $k 0) (== $l ())) () (cons-atom (car-atom $l) (mk:take (- $k 1) (cdr-atom $l)))))
(= (mk:drop $k $l) (if (or (== $k 0) (== $l ())) $l (mk:drop (- $k 1) (cdr-atom $l))))

;; An argument whose type U is not the expected T. With (Debug) in &kb, also
;; print the first place where U and T (reduced) differ.
(= (mk:mismatch $ctx $t $U $T)
   (if (== (collapse (match &kb (Debug) on)) ()) (Bad (argument mismatch in $t))
     (let $d (println! (MISMATCH (mk:first-diff $ctx $U $T 0)))
       (Bad (argument mismatch in $t)))))
(= (mk:first-diff $ctx $a $b $n)
   (if (> $n 40) (deep $a $b)
     (let* (($x (mk:whnf $a)) ($y (mk:whnf $b)))
       (if (mk:cv $ctx $x $y) same
         (let* ((($h1 $as1) (mk:spine $x ())) (($h2 $as2) (mk:spine $y ())))
           (if (and (== $h1 $h2) (== (size-atom $as1) (size-atom $as2)))
               (mk:first-diff-args $ctx $as1 $as2 $n)
               (case ($x $y)
                 ((((P $T1 $B1) (P $T2 $B2))
                   (if (mk:cv $ctx $T1 $T2) (mk:first-diff (mk:under $ctx $T1) $B1 $B2 (+ $n 1))
                       (mk:first-diff $ctx $T1 $T2 (+ $n 1))))
                  ($o (heads $h1 $h2 (args (size-atom $as1) (size-atom $as2)) (left $x) (right $y)))))))))))
(= (mk:first-diff-args $ctx $as $bs $n)
   (if (== $as ()) same
     (if (mk:cv $ctx (car-atom $as) (car-atom $bs)) (mk:first-diff-args $ctx (cdr-atom $as) (cdr-atom $bs) $n)
       (mk:first-diff $ctx (car-atom $as) (car-atom $bs) (+ $n 1)))))

(= (mk:idiv $a $b) (if (== $b 0) 0 (/ (- $a (% $a $b)) $b)))
(= (mk:ilog2 $a $acc) (if (< $a 2) $acc (mk:ilog2 (mk:idiv $a 2) (+ $acc 1))))
;; Bitwise and / or / xor, bit by bit from the lowest.
(= (mk:ibit $a $b $op)
   (if (and (== $a 0) (== $b 0)) 0
     (let* (($x (% $a 2)) ($y (% $b 2))
            ($z (case $op ((and (* $x $y)) (or (if (== (+ $x $y) 0) 0 1)) (xor (% (+ $x $y) 2))))))
       (+ $z (* 2 (mk:ibit (mk:idiv $a 2) (mk:idiv $b 2) $op))))))

;; A constructor's name without its universe levels: L.List.nil@0 -> L.List.nil
;; (recursor rules name constructors without levels).
(= (mk:base-name $c) (str:string->symbol (car-atom (str:split "@" (str:symbol->string $c)))))

;; Structure eta: c params f0 .. fn (c the constructor of structure s) is
;; convertible with y when every fi is convertible with (Pj s i y).
(= (mk:eta-struct $ctx $x $y)
   (let ($h $as) (mk:spine $x ())
     (case $h
       (((C $c)
         (case (collapse (match &kb (St $inst $c $np) ($inst $np)))
           (((($inst $np))
             (if (> (size-atom $as) $np)
                 (mk:eta-fields $ctx (mk:base-name $inst) 0 (mk:drop $np $as) $y)
                 false))
            ($o false))))
        ($o false)))))
(= (mk:eta-fields $ctx $s $i $fs $y)
   (if (== $fs ()) true
     (if (mk:cv $ctx (car-atom $fs) (Pj $s $i $y))
         (mk:eta-fields $ctx $s (+ $i 1) (cdr-atom $fs) $y)
         false)))
