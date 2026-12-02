;; Curried backward chainer with typed lambda abstraction, over the library
;; in the typed-arrow format (lib_0 .. lib_7.metta).  After
;; trueagi-io/chaining experimental/lambda-abstraction (bc), with:
;;
;; * typed λ: (λ (: _bd T) body), and dependent arrows (∀ (: _bd T) B)
;;   next to plain ones (-> A B);
;; * lemmas as rules (: name T) whose binders are MeTTa variables, so
;;   applying a lemma to an argument is unification of its binder with the
;;   argument (dependent application by unification);
;; * goals and hypotheses rigid: the variable bound at depth d is _bd, as in
;;   the library's own proofs (a hypothesis introduced at depth d is _bd).
;;
;; A query is (bc $env $d $k (: $prf $thrm)) as in the reference: $env the
;; hypotheses (Cons (: _bd T) ...), $d their number, $k the depth bound (Nat).
;; Results are the query with $prf filled by a proof tree whose application
;; arguments carry their types, ((f (: a A)) (: b B)); bc:term strips them.
;;
;; Tactics are steps of the proof tree:
;;   intro    (λ (: _bd A) body) for a goal (-> A B) or (∀ (: x A) B)
;;   apply    ((h (: a1 A1)) ... (: an An)) for a rule or hypothesis h whose
;;            type, after n arguments, unifies with the goal (exact: n = 0)
;;   unfold   a goal or hypothesis whose head is a definition is replaced by
;;            the definition's body; the proof term is unchanged (conversion),
;;            so meg_and, meg_or, ex, eq, Subq, ... hypotheses are eliminated
;;            and goals introduced through their definitions
;; Search order: a goal (-> A B) or ∀ is only introduced (intro is
;; invertible), other goals are applied or unfolded.  Premises are proved
;; fewest-unknowns first; term arguments are left to unification, and filled
;; from hypotheses and constants of their type only when still unknown.
;;
;; The knowledge base is the space &kb:
;;   (Rule head cost i name C T)  T opened; C a conclusion it offers, head its head
;;   (Def i name body)      definitions, rigid
;;   (Const i name T)       constants whose type is a type (set, Prop, ...)
;;   (Target i)             only entries before i are used
;; bc:load fills it from the library space (lib_0 .. lib_7.metta and lib_order.metta).

;; ------------------------------------------------------------ Nat

(= (fromNumber $n) (if (<= $n 0) Z (S (fromNumber (- $n 1)))))

;; ------------------------------------------------------------ terms

(= (bc:fresh) $x)

;; Shape of a term, decided on metatypes first: a term may contain unbound
;; variables, and a pattern such as (∀ $x $b) would bind a variable head.
(= (bc:kind $t)
   (if (== (get-metatype $t) Expression)
       (if (== $t ()) Atom
         (let $h (car-atom $t)
           (if (== (get-metatype $h) Symbol)
               (if (== (size-atom $t) 3)
                   (if (== $h ∀) Pi (if (== $h ->) Arrow (if (== $h λ) Lam (if (== $h :) Ann App))))
                   App)
               App)))
       Atom))

(= (bc:var? $t) (== (get-metatype $t) Variable))

;; Replace every binder by a fresh variable (scoped: an inner binder of the
;; same name shadows).  $s: list ((name var) ...).
(= (bc:open $t) (bc:op () $t))
(= (bc:op $s $t)
   (case (bc:kind $t)
     ((Atom (bc:lookup $s $t))
      (Pi (let (∀ (: $x $A) $B) $t
            (let $v (bc:fresh) (∀ (: $v (bc:op $s $A)) (bc:op (cons-atom ($x $v) $s) $B)))))
      (Lam (let (λ (: $x $A) $B) $t
             (let $v (bc:fresh) (λ (: $v (bc:op $s $A)) (bc:op (cons-atom ($x $v) $s) $B)))))
      (Arrow (let (-> $A $B) $t (-> (bc:op $s $A) (bc:op $s $B))))
      ($other (bc:op-list $s $t)))))
(= (bc:op-list $s $t)
   (if (== $t ()) ()
     (let* (($h (car-atom $t)) ($r (cdr-atom $t)))
       (cons-atom (bc:op $s $h) (bc:op-list $s $r)))))
(= (bc:lookup $s $x)
   (if (== $s ()) $x
     (let (($y $v) $r) ((car-atom $s) (cdr-atom $s))
       (if (== $x $y) $v (bc:lookup $r $x)))))

;; Replace the symbol $x by $u (for a goal binder not named after its depth).
(= (bc:subst $x $u $t)
   (case (bc:kind $t)
     ((Atom (if (== $t $x) $u $t))
      (Pi (let (∀ (: $y $A) $B) $t
            (∀ (: $y (bc:subst $x $u $A)) (if (== $y $x) $B (bc:subst $x $u $B)))))
      (Lam (let (λ (: $y $A) $B) $t
             (λ (: $y (bc:subst $x $u $A)) (if (== $y $x) $B (bc:subst $x $u $B)))))
      ($other (bc:subst-list $x $u $t)))))
(= (bc:subst-list $x $u $t)
   (if (== $t ()) ()
     (cons-atom (bc:subst $x $u (car-atom $t)) (bc:subst-list $x $u (cdr-atom $t)))))

;; The unbound variables of a term, as a list.
(= (bc:vars $t)
   (if (bc:var? $t) ($t)
     (if (== (get-metatype $t) Expression)
         (if (== $t ()) () (bc:append (bc:vars (car-atom $t)) (bc:vars (cdr-atom $t))))
         ())))

;; Does the symbol $h occur free in $t ($s: the binder names in scope)?
(= (bc:free-in $h $s $t)
   (case (bc:kind $t)
     ((Atom (if (== $t $h) (if (== (bc:member $h $s) True) False True) False))
      (Pi (let (∀ (: $x $A) $B) $t (bc:or (bc:free-in $h $s $A) (bc:free-in $h (cons-atom $x $s) $B))))
      (Lam (let (λ (: $x $A) $B) $t (bc:or (bc:free-in $h $s $A) (bc:free-in $h (cons-atom $x $s) $B))))
      ($other (bc:free-in-list $h $s $t)))))
(= (bc:free-in-list $h $s $t)
   (if (== $t ()) False
     (bc:or (bc:free-in $h $s (car-atom $t)) (bc:free-in-list $h $s (cdr-atom $t)))))
(= (bc:or $a $b) (if (== $a True) True $b))

;; A closed proof term: no MeTTa variables, and every _bk bound.
(= (bc:closed? $t) (bc:closed $t ()))
(= (bc:closed $t $s)
   (case (bc:kind $t)
     ((Atom (if (bc:var? $t) False
              (if (== (get-metatype $t) Symbol)
                  (if (== (bc:member $t $s) True) True
                    (if (== (collapse (match &self (Level $d $t) $d)) ()) True False))
                  True)))
      (Pi (let (∀ (: $x $A) $B) $t (bc:and (bc:closed $A $s) (bc:closed $B (cons-atom $x $s)))))
      (Lam (let (λ (: $x $A) $B) $t (bc:and (bc:closed $A $s) (bc:closed $B (cons-atom $x $s)))))
      ($other (bc:closed-list $t $s)))))
(= (bc:closed-list $t $s)
   (if (== $t ()) True (bc:and (bc:closed (car-atom $t) $s) (bc:closed-list (cdr-atom $t) $s))))
(= (bc:and $a $b) (if (== $a True) $b False))

;; Number of unbound variables in a term.
(= (bc:nvars $t)
   (if (bc:var? $t) 1
     (if (== (get-metatype $t) Expression)
         (if (== $t ()) 0 (+ (bc:nvars (car-atom $t)) (bc:nvars (cdr-atom $t))))
         0)))

;; ------------------------------------------------------------ unfolding

;; Head symbol of an application or constant, else Flex.
(= (bc:head $t)
   (case (bc:kind $t)
     ((Atom (if (== (get-metatype $t) Symbol) $t Flex))
      (App (let $h (car-atom $t) (if (== (get-metatype $h) Symbol) $h Flex)))
      ($other $other))))

;; Apply $f to the list of arguments $as, β-reducing an opened λ by
;; unification of its binder with the argument.
(= (bc:apply $f $as)
   (if (== $as ()) $f
     (if (== (bc:kind $f) Lam)
         (let (λ (: $v $A) $b) $f
           (let $v (car-atom $as) (bc:apply $b (cdr-atom $as))))
         (if (== (bc:kind $f) App)
             (bc:append $f $as)
             (cons-atom $f $as)))))
(= (bc:append $xs $ys)
   (if (== $xs ()) $ys (cons-atom (car-atom $xs) (bc:append (cdr-atom $xs) $ys))))

;; Head β-normal form: a head λ applied to arguments is reduced.  The λ is
;; copied first: reducing by unification would bind its own binder, which
;; may be shared with the proof term (a motive, say).
(= (bc:whnf $t)
   (if (== (bc:kind $t) App)
       (let $h (car-atom $t)
         (if (== (bc:kind $h) Lam) (bc:whnf (bc:apply (bc:open $h) (cdr-atom $t))) $t))
       $t))

;; One δ step at the head, then head β; empty if the head is not a definition.
(= (bc:unfold $t)
   (let* (($h (bc:head $t))
          ($body (match &kb (Def $i $h $b) (if (bc:before $i) $b (empty)))))
     (bc:unfold-with $t $body)))
(= (bc:unfold-any $t)
   (let* (($h (bc:head $t)) ($body (match &kb (Def $i $h $b) $b)))
     (bc:unfold-with $t $body)))
(= (bc:unfold-with $t $body)
   (let $u 0
     (bc:whnf (if (== (bc:kind $t) App)
                  (bc:apply (bc:open $body) (cdr-atom $t))
                  (bc:open $body)))))

(= (bc:before $i) (match &kb (Target $j) (< $i $j)))

;; ------------------------------------------------------------ apply

;; Peel arguments off a rule or hypothesis type $T until it unifies with the
;; goal $g.  $pf is the proof tree so far (the rule's name to begin with);
;; result ($pf2 $args): the tree applied to the arguments (: $a A), $a fresh
;; for a premise and the binder's own variable for a ∀.  $bs: the ∀ binders
;; passed, with their types.  On the way, a type
;;   (iff A B)       is used as (-> A B) through iffEL, or (-> B A) through iffER
;;   (meg_and A B)   as A through andEL, or B through andER
;;                   (through their definitions only before these lemmas: the
;;                   ∀-encoding concludes a bare variable, fits every goal, and
;;                   would be split again at every depth)
;;   (c ...)         c a definition: as its body (no proof step: conversion)
;; and a conclusion ($P a1 .. an), $P one of the binders, unifies with the
;; goal by abstracting a1 .. an out of it (higher-order pattern; this is
;; how an eq hypothesis rewrites, and how induction finds its motive).
;; Declared untyped for PeTTa: its parameter inference loops on bc:peel,
;; which passes ($pf (: $p $A)) back to itself (a cyclic inferred type).
(: bc:peel (-> %Undefined% %Undefined% %Undefined% %Undefined% %Undefined%))
(= (bc:peel $pf $T $g $bs) (let $T $g ($pf ())))
(= (bc:peel $pf $T $g $bs) (bc:peel-ho $pf $T $g $bs))
(= (bc:peel $pf $T $g $bs)
   (case (bc:kind $T)
     ((Arrow (let* (((-> $A $B) $T)
                    (($pf2 $as) (bc:peel ($pf (: $p $A)) $B $g $bs)))
               ($pf2 (cons-atom (: $p $A) $as))))
      (Pi (let* (((∀ (: $x $A) $B) $T)
                 (($pf2 $as) (bc:peel ($pf (: $x $A)) $B $g (cons-atom ($x $A) $bs))))
            ($pf2 (cons-atom (: $x $A) $as))))
      (Atom (if (bc:var? $T) (empty) (bc:peel $pf (bc:unfold $T) $g $bs)))
      (App (let ($pf2 $T2) (bc:project $pf $T) (bc:peel $pf2 $T2 $g $bs)))
      ($other (empty)))))

(= (bc:project $pf $T)
   (let $h (bc:head $T)
     (if (== $h iff)
         (let (iff $A $B) $T
           (if (bc:before 64)
               (superpose ((bc:use iffEL 63 $A $B $pf $T (-> $A $B))
                           (bc:use iffER 64 $A $B $pf $T (-> $B $A))))
               ($pf (bc:unfold $T))))
         (if (== $h meg_and)
             (let (meg_and $A $B) $T
               (if (bc:before 50)
                   (superpose ((bc:use andEL 49 $A $B $pf $T $A)
                               (bc:use andER 50 $A $B $pf $T $B)))
                   ($pf (bc:unfold $T))))
             (if (== (bc:kind (car-atom $T)) Lam)
                 ($pf (bc:whnf $T))
                 ($pf (bc:unfold $T)))))))
(= (bc:use $lemma $i $A $B $pf $T $T2)
   (if (bc:before $i) (((($lemma (: $A Prop)) (: $B Prop)) (: $pf $T)) $T2) (empty)))

(= (bc:peel-ho $pf $T $g $bs)
   (if (== (bc:kind $T) App)
       (let* (($P (car-atom $T)) ($as (cdr-atom $T)))
         (if (bc:var? $P)
             (if (== (bc:nvars $as) 0)
                 (let* (($PT (bc:type-in $bs $P))
                        ($m (bc:motive $as $PT $g)))
                   (if (== (bc:body-of $m) $g) (empty)    ; abstracts nothing
                     (let $P $m ($pf ()))))
                 (empty))
             (empty)))
       (empty)))
(= (bc:type-in $bs $x)
   (if (== $bs ()) (empty)
     (let (($y $A) $r) ((car-atom $bs) (cdr-atom $bs))
       (if (== $x $y) $A (bc:type-in $r $x)))))
;; λ v1 .. vn. g with a1 .. an replaced by v1 .. vn, typed from $P's type.
(= (bc:motive $as $PT $g)
   (if (== $as ())
       $g
       (let* (($a (car-atom $as)) (($D $R) (bc:dom-cod $PT)) ($v (bc:fresh)))
         (λ (: $v $D) (bc:motive (cdr-atom $as) $R (bc:replace $a $v $g))))))
(= (bc:dom-cod $PT)
   (case (bc:kind $PT)
     ((Arrow (let (-> $D $R) $PT ($D $R)))
      (Pi (let (∀ (: $x $D) $R) $PT ($D $R)))
      ($other (empty)))))
(= (bc:body-of $m)
   (if (== (bc:kind $m) Lam) (let (λ (: $v $D) $b) $m (bc:body-of $b)) $m))
(= (bc:replace $a $v $t)
   (if (== $t $a) $v
     (if (== (get-metatype $t) Expression)
         (if (== $t ()) () (cons-atom (bc:replace $a $v (car-atom $t)) (bc:replace $a $v (cdr-atom $t))))
         $t)))

;; Hypotheses, then rules, that may prove the goal $g.  A rule is found by
;; unifying the conclusion it offers with the goal inside the match, so only
;; rules that fit are copied out of the space; cheaper rules first.  Rules
;; whose conclusion is a bare variable (FalseE, or and ex elimination, ...)
;; fit every goal; they are used only with (UseFlex) in &kb.  Hypotheses are
;; always used, eliminating meg_or, ex, meg_False through their definitions.
(= (bc:heads $env $g)
   (let $e (superpose $env) (let (: $x $U) $e (: $x (bc:open $U)))))
(= (bc:heads $env $g)
   (let* (($h (bc:head $g)) ($cs (bc:costs)) ($c (superpose $cs)))
     (match &kb (Rule $h $c $i $n $g $T) (if (bc:before $i) (: $n $T) (empty)))))
(= (bc:heads $env $g)
   (match &kb (UseFlex)
     (match &kb (Rule Flex $c $i $n $C $T) (if (bc:before $i) (: $n $T) (empty)))))

;; Is $A a type (an argument of type $A is a term, not a proof)?
(= (bc:type? $A)
   (case (bc:kind $A)
     ((Atom (if (bc:var? $A) False (if (== $A set) True (if (== $A Prop) True (if (== $A meg_Type) True False)))))
      (Arrow (let (-> $X $Y) $A (bc:type? $Y)))
      (Pi (let (∀ (: $x $X) $Y) $A (bc:type? $Y)))
      ($other False))))

;; Order of the premises: bound terms 0, proofs by unknowns, unknown terms
;; and premises whose type is unknown last.
(= (bc:score $arg)
   (let (: $a $A) $arg
     (if (bc:var? $A) 1000
       (if (== (bc:type? $A) True) (if (bc:var? $a) 900 0) (+ 1 (bc:nvars $A))))))
(= (bc:best $args $i $bi $bs)
   (if (== $args ()) $bi
     (let $s (bc:score (car-atom $args))
       (if (< $s $bs) (bc:best (cdr-atom $args) (+ $i 1) $i $s)
         (bc:best (cdr-atom $args) (+ $i 1) $bi $bs)))))
(= (bc:nth $xs $i) (if (== $i 0) (car-atom $xs) (bc:nth (cdr-atom $xs) (- $i 1))))
(= (bc:drop-nth $xs $i)
   (if (== $i 0) (cdr-atom $xs) (cons-atom (car-atom $xs) (bc:drop-nth (cdr-atom $xs) (- $i 1)))))

;; Prove the arguments; they share variables, so each proof is unified back.
(= (bc:args $env $d $k $args)
   (if (== $args ()) ()
     (let* (($i (bc:best $args 0 0 100000))
            ($arg (bc:nth $args $i))
            ($rest (bc:drop-nth $args $i))
            ($ok (bc:arg $env $d $k $arg)))
       (bc:args $env $d $k $rest))))
(= (bc:arg $env $d $k $arg)
   (let (: $a $A) $arg
     (if (bc:var? $A) (empty)
       (if (== (bc:type? $A) True)
           (if (bc:var? $a) (let $a (bc:term-of $env $A) ok) ok)
           (let (: $q $A2) (bc $env $d $k (: $a $A)) (let $a $q ok))))))

;; A hypothesis or constant of type $A, for an argument nothing determined.
(= (bc:term-of $env $A)
   (superpose ((let $e (superpose $env) (let (: $x $U) $e (if (== $U $A) $x (empty))))
               (match &kb (Const $i $c $A) (if (bc:before $i) $c (empty))))))

;; ------------------------------------------------------------ bc

(= (bc:level $d) (match &self (Level $d $s) $s))

;; Intro: (-> A B) and (∀ (: x A) B) goals.  Not counted in the depth.
(= (bc $env $d $k (: $prf $thrm0))
   (let $thrm (bc:whnf $thrm0) (bc:intro-or-goal $env $d $k $prf $thrm $thrm0)))
(= (bc:intro-or-goal $env $d $k $prf $thrm $thrm0)
   (case (bc:kind $thrm)
     ((Arrow (let* (((-> $A $B) $thrm) ($h (bc:level $d))
                    ((: $body $B2) (bc (cons-atom (: $h $A) $env) (+ $d 1) $k (: $b $B))))
               (: (λ (: $h $A) $body) $thrm0)))
      (Pi (let* (((∀ (: $x $A) $B) $thrm) ($h (bc:level $d))
                 ($B1 (if (bc:var? $x) (let $x $h $B) (if (== $x $h) $B (bc:subst $x $h $B))))
                 ($vs (bc:vars ($A $B1)))
                 ((: $body $B2) (bc (cons-atom (: $h $A) $env) (+ $d 1) $k (: $b $B1))))
            (bc:scoped $h $vs (: (λ (: $h $A) $body) $thrm0))))
      (Atom (if (bc:var? $thrm) (empty) (let (: $p $G) (bc:goal $env $d $k $prf $thrm) (: $p $thrm0))))
      (App (let (: $p $G) (bc:goal $env $d $k $prf $thrm) (: $p $thrm0)))
      ($other (empty)))))

;; Fuel: every goal costs one unit of (Fuel n) in &kb; with none left, every
;; branch fails.  A step budget, so a run does not depend on machine speed.
(= (bc:tick)
   (match &kb (Fuel $n)
     (if (> $n 0)
         (let* (($m (- $n 1)) ($r (remove-atom &kb (Fuel $n))) ($a (add-atom &kb (Fuel $m)))) ok)
         (empty))))
(= (bc:set-fuel $n)
   (let $gone (collapse (match &kb (Fuel $k) (remove-atom &kb (Fuel $k))))
     (add-atom &kb (Fuel $n))))
(= (bc:fuel) (match &kb (Fuel $n) $n))

;; Eigenvariable condition: the variables the goal had before the intro of
;; _bd ($vs, now bound or not) must not have been bound to terms using _bd,
;; which would let _bd escape its λ.
(= (bc:scoped $h $vs $result)
   (if (== (bc:free-in $h () $vs) True) (empty) $result))

;; Apply, or unfold the goal.  An application with premises to prove is one
;; depth step; one whose arguments are all fixed by unification (exact) is
;; free, as the KB and environment matches are in the reference bc.
(= (bc:goal $env $d $k $prf $thrm)
   (let* (($fuel (bc:tick))
          ((: $h $T) (bc:heads $env $thrm))
          (($pf $args) (bc:peel $h $T $thrm ()))
          ($ok (if (== (bc:fixed? $args) True) ok (bc:premises $env $d $k $args))))
     (: $pf $thrm)))
(= (bc:goal $env $d $k $prf $thrm)
   (let* (($g2 (bc:unfold $thrm))
          ($bv (bc:var-list (bc:binders $g2)))
          ((: $p $G) (bc $env $d $k (: $prf $g2))))
     (bc:alpha $d $bv (: $p $thrm))))

;; Unfolding a goal opens the binders inside the definition to variables;
;; unification may rename them (α) but not instantiate them: a bound
;; variable unified with an outside term changes the proposition (PNoLe
;; with its arguments swapped matched PNoLe the other way round).  So the
;; binder variables must still be distinct variables, or eigenvariables of
;; later intros, after the proof.
(= (bc:alpha $d $bv $result) (if (== (bc:distinct-binders? $d $bv) True) $result (empty)))
(= (bc:binders $t)
   (case (bc:kind $t)
     ((Pi (let (∀ (: $x $A) $B) $t (cons-atom $x (bc:append (bc:binders $A) (bc:binders $B)))))
      (Lam (let (λ (: $x $A) $B) $t (cons-atom $x (bc:append (bc:binders $A) (bc:binders $B)))))
      (Atom ())
      ($other (bc:binders-list $t)))))
(= (bc:binders-list $t)
   (if (== $t ()) () (bc:append (bc:binders (car-atom $t)) (bc:binders-list (cdr-atom $t)))))
(= (bc:var-list $xs)
   (if (== $xs ()) ()
     (let $r (bc:var-list (cdr-atom $xs))
       (if (bc:var? (car-atom $xs)) (cons-atom (car-atom $xs) $r) $r))))
(= (bc:distinct-binders? $d $xs)
   (if (== $xs ()) True
     (let* (($h (car-atom $xs)) ($r (cdr-atom $xs)))
       (if (== (bc:binder-ok? $d $h) True)
           (if (== (bc:memq $h $r) True) False (bc:distinct-binders? $d $r))
           False))))
;; Still a variable, or the eigenvariable of an intro made after the unfold
;; (a level >= the depth $d of the unfolded goal).
(= (bc:binder-ok? $d $h)
   (if (bc:var? $h) True
     (if (== (get-metatype $h) Symbol)
         (case (collapse (match &self (Level $n $h) $n))
           ((($n) (if (>= $n $d) True False)) ($o False)))
         False)))
(= (bc:memq $x $xs)
   (if (== $xs ()) False (if (== $x (car-atom $xs)) True (bc:memq $x (cdr-atom $xs)))))
;; A goal whose head is not a definition (In, eq, ...): unfold one definition
;; at the head of an argument instead, as (In x (Sing x)) -> (In x (UPair x x)).
(= (bc:goal $env $d $k $prf $thrm)
   (if (== (bc:kind $thrm) App)
       (if (== (let $hd (bc:head $thrm) (collapse (match &kb (Def $i $hd $b) x))) ())
           (let* (($as (bc:unfold-args (cdr-atom $thrm)))
                  ($g2 (cons-atom (car-atom $thrm) $as))
                  ($bv (bc:var-list (bc:binders $g2)))
                  ((: $p $G) (bc $env $d $k (: $prf $g2))))
             (bc:alpha $d $bv (: $p $thrm)))
           (empty))
       (empty)))
;; The argument list with exactly one argument unfolded, each choice in turn.
(= (bc:unfold-args $as)
   (if (== $as ()) (empty)
     (let* (($a (car-atom $as)) ($r (cdr-atom $as)))
       (superpose ((let $a2 (bc:unfold $a) (cons-atom $a2 $r))
                   (let $r2 (bc:unfold-args $r) (cons-atom $a $r2)))))))
(= (bc:premises $env $d (S $k) $args) (bc:args $env $d $k $args))
(= (bc:fixed? $args)
   (if (== $args ()) True
     (if (== (bc:score (car-atom $args)) 0) (bc:fixed? (cdr-atom $args)) False)))

;; ------------------------------------------------------------ proof terms

;; The λ-term of a proof tree, in the library's format: argument types
;; stripped, applications n-ary ((f (: a A)) (: b B)) -> (f a b), and every
;; binder named after its depth (the kernel reads _bn at depth d as the
;; variable d-1-n binders up; -> counts as a binder for its codomain).
(= (bc:term $t) (bc:rl () 0 (bc:strip $t)))
(= (bc:strip $t)
   (case (bc:kind $t)
     ((Ann (let (: $x $X) $t (bc:strip $x)))
      (Lam (let (λ (: $x $A) $b) $t (λ (: $x $A) (bc:strip $b))))
      (App (if (== (size-atom $t) 2)
               (let ($f $a) $t (bc:app (bc:strip $f) (bc:strip $a)))
               $t))
      ($other $t))))
(= (bc:app $f $a)
   (if (== (bc:kind $f) App) (bc:append $f ($a)) ($f $a)))
(= (bc:rl $s $d $t)
   (case (bc:kind $t)
     ((Atom (bc:lookup $s $t))
      (Pi (let* (((∀ (: $x $A) $B) $t) ($n (bc:level $d)))
            (∀ (: $n (bc:rl $s $d $A)) (bc:rl (cons-atom ($x $n) $s) (+ $d 1) $B))))
      (Lam (let* (((λ (: $x $A) $B) $t) ($n (bc:level $d)))
             (λ (: $n (bc:rl $s $d $A)) (bc:rl (cons-atom ($x $n) $s) (+ $d 1) $B))))
      (Arrow (let (-> $A $B) $t (-> (bc:rl $s $d $A) (bc:rl $s (+ $d 1) $B))))
      ($other (bc:rl-list $s $d $t)))))
(= (bc:rl-list $s $d $t)
   (if (== $t ()) ()
     (cons-atom (bc:rl $s $d (car-atom $t)) (bc:rl-list $s $d (cdr-atom $t)))))

;; ------------------------------------------------------------ loading

;; From the library space: rules, definitions and constants, each with its
;; library position.
;; Each rule carries a cost, and bc tries rules cheapest first: fewer
;; premises first, and a conclusion with at most one symbol, such as
;; (In $x $Y), which fits every goal of its head, after the others.
;; (Space matches come in no fixed order, so the order is by query.)
(= (bc:load $lib)
   (let $n (collapse (match $lib (Order $i $name $kind) (bc:load-one $lib $i $name $kind)))
     (size-atom $n)))
(= (bc:costs) (0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38))
(= (bc:cost $R $C)
   (let* (($p (bc:npremises $R)) ($c (bc:nsyms $C)))
     (+ (* 2 (if (> $p 15) 15 $p)) (if (<= $c 1) 8 0))))
(= (bc:npremises $T)
   (case (bc:kind $T)
     ((Arrow (let (-> $A $B) $T (+ 1 (bc:npremises $B))))
      (Pi (let (∀ (: $x $A) $B) $T (+ (if (== (bc:type? $A) True) 0 1) (bc:npremises $B))))
      ($other 0))))
(= (bc:nsyms $t)
   (if (== (get-metatype $t) Symbol) 1
     (if (== (get-metatype $t) Expression)
         (if (== $t ()) 0 (+ (bc:nsyms (car-atom $t)) (bc:nsyms (cdr-atom $t))))
         0)))
(= (bc:load-one $lib $i $name axiom)
   (match $lib (: $name $T) (bc:add $i $name $T)))
(= (bc:load-one $lib $i $name theorem)
   (match $lib (= $name $P) (match $lib (: $P $T) (bc:add $i $name $T))))
(= (bc:load-one $lib $i $name definition)
   (match $lib (= $name $B)
     (let $d (add-atom &kb (Def $i $name $B))
       (match $lib (: $B $T) (bc:add $i $name $T)))))
(= (bc:add $i $name $T)
   (if (== (bc:type? $T) True)
       (add-atom &kb (Const $i $name $T))
       (let* (($R (bc:open $T))
              ($C (bc:concls-of (bc:conclusion $R))) ($h (bc:head $C)) ($cost (bc:cost $R $C)))
         (add-atom &kb (Rule $h $cost $i $name $C $R)))))  ; add-atom does not evaluate
;; The conclusions a rule offers: its own, either side of an iff or meg_and,
;; and those reached by unfolding (meg_not X offers meg_False); a bare
;; variable only if the conclusion itself is one.  Each shares the rule's
;; variables, so a match against the goal filters and instantiates at once.
(= (bc:concls-of $c) $c)
(= (bc:concls-of $c)
   (let $h (bc:head $c)
     (if (== $h Flex) (empty)
       (if (== $h iff) (let (iff $A $B) $c (superpose ((bc:concls-of $A) (bc:concls-of $B))))
         (if (== $h meg_and) (let (meg_and $A $B) $c (superpose ((bc:concls-of $A) (bc:concls-of $B))))
           (let $u (bc:conclusion (bc:unfold-any $c))
             (if (== (bc:head $u) Flex) (empty) (bc:concls-of $u))))))))
(= (bc:dedup $xs)
   (if (== $xs ()) ()
     (let* (($x (car-atom $xs)) ($r (bc:dedup (cdr-atom $xs))))
       (if (== (bc:member $x $r) True) $r (cons-atom $x $r)))))
(= (bc:member $x $xs)
   (if (== $xs ()) False (if (== $x (car-atom $xs)) True (bc:member $x (cdr-atom $xs)))))
(= (bc:conclusion $T)
   (case (bc:kind $T)
     ((Arrow (let (-> $A $B) $T (bc:conclusion $B)))
      (Pi (let (∀ (: $x $A) $B) $T (bc:conclusion $B)))
      ($other $T))))

(= (bc:set-target $i)
   (let $gone (collapse (match &kb (Target $j) (remove-atom &kb (Target $j))))
     (add-atom &kb (Target $i))))
