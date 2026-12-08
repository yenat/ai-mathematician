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
;; Depth-limited: PeTTa's unification has no occurs check, so a bad match can
;; build a cyclic term; past depth 2000 the term counts as escaping (rejected).
(= (bc:free-in $h $s $t) (bc:free-in-d $h $s $t 2000))
(= (bc:free-in-d $h $s $t $n)
   (if (<= $n 0) True
     (case (bc:kind $t)
       ((Atom (if (== $t $h) (if (== (bc:member $h $s) True) False True) False))
        (Pi (let (∀ (: $x $A) $B) $t
              (bc:or (bc:free-in-d $h $s $A (- $n 1)) (bc:free-in-d $h (cons-atom $x $s) $B (- $n 1)))))
        (Lam (let (λ (: $x $A) $B) $t
               (bc:or (bc:free-in-d $h $s $A (- $n 1)) (bc:free-in-d $h (cons-atom $x $s) $B (- $n 1)))))
        ($other (bc:free-in-list $h $s $t (- $n 1)))))))
(= (bc:free-in-list $h $s $t $n)
   (if (<= $n 0) True
     (if (== $t ()) False
       (bc:or (bc:free-in-d $h $s (car-atom $t) $n) (bc:free-in-list $h $s (cdr-atom $t) (- $n 1))))))
(= (bc:or $a $b) (if (== $a True) True $b))

;; A closed proof term: no MeTTa variables, and every _bk bound.
;; Depth-limited like bc:free-in: a cyclic term (no occurs check) is not closed.
(= (bc:closed? $t) (bc:closed $t () 5000))
(= (bc:closed $t $s $n)
   (if (<= $n 0) False
     (case (bc:kind $t)
       ((Atom (if (bc:var? $t) False
                (if (== (get-metatype $t) Symbol)
                    (if (== (bc:member $t $s) True) True
                      (if (== (collapse (match &self (Level $d $t) $d)) ()) True False))
                    True)))
        (Pi (let (∀ (: $x $A) $B) $t
              (bc:and (bc:closed $A $s (- $n 1)) (bc:closed $B (cons-atom $x $s) (- $n 1)))))
        (Lam (let (λ (: $x $A) $B) $t
               (bc:and (bc:closed $A $s (- $n 1)) (bc:closed $B (cons-atom $x $s) (- $n 1)))))
        ($other (bc:closed-list $t $s (- $n 1)))))))
(= (bc:closed-list $t $s $n)
   (if (<= $n 0) False
     (if (== $t ()) True
       (bc:and (bc:closed (car-atom $t) $s $n) (bc:closed-list (cdr-atom $t) $s (- $n 1))))))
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
         (if (== (bc:kind $h) Lam) (bc:whnf (bc:apply (bc:open $h) (cdr-atom $t)))
           (if (== (bc:kind $h) App) (bc:whnf (bc:append $h (cdr-atom $t))) $t)))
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
     (bc:eta (bc:nf (if (== (bc:kind $t) App)
                (bc:apply (bc:open $body) (cdr-atom $t))
                (bc:open $body))))))

;; β-normal form: redexes under binders and in arguments are reduced too.  An
;; η-long argument such as (λ y. F y) substituted into a definition leaves
;; ((λ y. F y) x) inside it, which no rule conclusion (F x) unifies with
;; (famunionI: (famunion X (λ y. F y)) unfolds to Union (Repl X (λ x. (λ y. F y) x))).
(= (bc:nf $t)
   (let $w (bc:whnf $t)
     (case (bc:kind $w)
       ((Atom $w)
        (Pi (let (∀ (: $x $A) $B) $w (∀ (: $x (bc:nf $A)) (bc:nf $B))))
        (Lam (let (λ (: $x $A) $B) $w (λ (: $x (bc:nf $A)) (bc:nf $B))))
        (Arrow (let (-> $A $B) $w (-> (bc:nf $A) (bc:nf $B))))
        (Ann (let (: $x $A) $w (: (bc:nf $x) (bc:nf $A))))
        (App (let $l (bc:nf-list $w)
               (if (== (bc:kind (car-atom $l)) Lam) (bc:nf $l)
                 ;; ((f a) b) -> (f a b): a contracted predicate (bij X X), applied
                 (if (== (bc:kind (car-atom $l)) App) (bc:append (car-atom $l) (cdr-atom $l)) $l))))
        ($other $w)))))
(= (bc:nf-list $t)
   (if (== $t ()) () (cons-atom (bc:nf (car-atom $t)) (bc:nf-list (cdr-atom $t)))))

;; η-contraction: (λ (: y A) (F .. y)) with y not in F .. becomes (F ..).  The
;; library states predicates η-long, SepI ends in (Sep X (λ y. P y)): only
;; contracted to (Sep X P) does it unify with (Sep X (λ v. nIn v Y)), binding
;; P to the λ, and its premise (P x) then β-reduces to (nIn x Y).  Applied to
;; rule types and definitions at load, to goals and to unfolded terms.
(= (bc:eta $t)
   (case (bc:kind $t)
     ((Atom $t)
      (Lam (let (λ (: $x $A) $B) $t (bc:eta-lam $x (bc:eta $A) (bc:eta $B))))
      (Pi (let (∀ (: $x $A) $B) $t (∀ (: $x (bc:eta $A)) (bc:eta $B))))
      (Arrow (let (-> $A $B) $t (-> (bc:eta $A) (bc:eta $B))))
      (Ann (let (: $x $A) $t (: (bc:eta $x) (bc:eta $A))))
      ($other (bc:eta-list $t)))))
(= (bc:eta-list $t)
   (if (== $t ()) () (cons-atom (bc:eta (car-atom $t)) (bc:eta-list (cdr-atom $t)))))
(= (bc:eta-lam $x $A $B)
   (if (== (bc:kind $B) App)
       (let* (($n (size-atom $B)) ($init (bc:init $B)))
         (if (== (bc:last $B) $x)
             (if (== (bc:occurs? $x $init) True) (λ (: $x $A) $B)
               (if (== $n 2) (car-atom $init) $init))
             (λ (: $x $A) $B)))
       (λ (: $x $A) $B)))
(= (bc:last $xs) (if (== (cdr-atom $xs) ()) (car-atom $xs) (bc:last (cdr-atom $xs))))
(= (bc:init $xs) (if (== (cdr-atom $xs) ()) () (cons-atom (car-atom $xs) (bc:init (cdr-atom $xs)))))
(= (bc:occurs? $x $t)
   (if (== $t $x) True
     (if (== (get-metatype $t) Expression)
         (if (== $t ()) False
           (if (== (bc:occurs? $x (car-atom $t)) True) True (bc:occurs? $x (cdr-atom $t))))
         False)))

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
(= (bc:peel $pf $T $g $bs)
   (if (== (collapse (let $T $g x)) ())
       (let $ok (bc:ho-unify $T $g $bs True (== (bc:head-of $g) eq)) ($pf ()))
       (let $T $g ($pf ()))))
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
;; Unification with higher-order patterns anywhere inside: a subterm (P a1 .. an),
;; P a ∀-binder of the rule ($bs) still unbound and a1 .. an closed, unifies with
;; t by P := λ v1 .. vn. t[ai := vi] (as bc:peel-ho does for a whole conclusion).
;; SepE's conclusion (meg_and (In x X) (P x)) meets (meg_and (In z X) (In z Y)):
;; x := z, then P := λ v. In v Y.  Used only where plain unification fails; a
;; whole conclusion (P a ..) is left to bc:peel-ho ($top).
(= (bc:ho-unify $p $g $bs $top $dl)
   (if (bc:var? $p) (bc:bind $p $g)
     (if (== (get-metatype $p) Expression)
         (if (== (bc:flex-pattern? $p $bs) True)
             (if (== $top True) (empty)
               (let* (($P (car-atom $p)) ($as (cdr-atom $p))
                      ($m (bc:motive $as (bc:type-in $bs $P) $g)))
                 (if (== (bc:body-of $m) $g) (empty)    ; abstracts nothing
                   (bc:bind $P $m))))
             (if (== (get-metatype $g) Expression)
                 (bc:ho-unify-app $p $g $bs $dl)
                 (if (bc:var? $g) (bc:bind $g $p) (empty))))
         (if (bc:var? $g) (bc:bind $g $p) (let $p $g ok)))))
;; Two applications.  A β-redex the earlier bindings made ((λ ..) a) is
;; reduced first; two different constant heads meet by one δ step on either
;; side when that gives the other's head, inside eq goals only ($dl; lazy δ: nat_primrec_S's
;; (f n (nat_primrec z f n)) with f := λ a b. mul_nat x b meets
;; (mul_nat x (exp_nat x n)), exp_nat x n being nat_primrec 1 .. n).
(= (bc:ho-unify-app $p $g $bs $dl)
   (let $hp (car-atom $p)
     (if (== (bc:kind $hp) Lam) (bc:ho-unify (bc:whnf $p) $g $bs False $dl)
       (let $hg (car-atom $g)
         (if (== (bc:same-or-flex? $hp $hg) True)
             (if (== (size-atom $p) (size-atom $g)) (bc:ho-unify-list $p $g $bs $dl) (empty))
             (if (== $dl False) (empty) (let $g2 (bc:unfold $g)
               (if (== (bc:head-of $g2) $hp) (bc:ho-unify $p $g2 $bs False $dl)
                 (let $p2 (bc:unfold $p)
                   (if (== (bc:head-of $p2) $hg) (bc:ho-unify $p2 $g $bs False $dl) (empty)))))))))))
(= (bc:same-or-flex? $a $b)
   (if (bc:var? $a) True
     (if (bc:var? $b) True
       (if (== (get-metatype $a) Symbol) (if (== (get-metatype $b) Symbol) (== $a $b) True) True))))
(= (bc:head-of $t) (if (== (get-metatype $t) Expression) (car-atom $t) $t))
;; Bind variable $v to $t with an occurs check: PeTTa unifies without one, and a
;; cyclic term (v := f v) made bc:nvars recurse until the stack filled memory.
(= (bc:bind $v $t)
   (if (== $v $t) ok
     (if (== (bc:occurs? $v $t) True) (empty) (let $v $t ok))))
(= (bc:ho-unify-list $ps $gs $bs $dl)
   (if (== $ps ()) ok
     (let* (($a (bc:ho-unify (car-atom $ps) (car-atom $gs) $bs False $dl)))
       (bc:ho-unify-list (cdr-atom $ps) (cdr-atom $gs) $bs $dl))))
(= (bc:flex-pattern? $p $bs)
   (if (== $p ()) False
     (let $P (car-atom $p)
       (if (bc:var? $P)
           (if (== (bc:nvars (cdr-atom $p)) 0)
               (case (collapse (bc:type-in $bs $P)) ((() False) ($o True)))
               False)
           False))))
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
(= (bc:heads $env $g $cs $k)
   (let $e (superpose $env) (let (: $x $U) $e (: $x (bc:open $U)))))
(= (bc:heads $env $g $cs $k)
   (let* (($h (bc:head $g)) ($c (superpose $cs)))
     (match &kb (Rule $h $c $i $n $g $T) (if (bc:allowed $i $n) (: $n $T) (empty)))))
(= (bc:heads $env $g $cs $k)
   (match &kb (UseFlex)
     (match &kb (Rule Flex $c $i $n $C $T) (if (bc:allowed $i $n) (: $n $T) (empty)))))


;; Case analysis (elimination rules whose conclusion is a bare variable:
;; UPairE, binunionE', ex elimination, ...).  They fit every goal, so they are
;; used only with hints, only hinted ones, only when their first proof premise
;; (x ∈ {y, z} for UPairE) matches a hypothesis, and only at the top goal of a
;; deepening round: tried at every subgoal they split the same hypothesis
;; again and again.  The cases are then proved by the ordinary steps.
(= (bc:goal $env $d $k $prf $thrm)
   (if (== (collapse (match &kb (HintMode) x)) ()) (empty)
     (if (== (bc:cases-off?) True) (empty)
     (if (== $k (bc:root-k))
         (let* (($fuel (bc:tick))
                ((: $h $T) (bc:case-rules $env))
                (($pf $args) (bc:peel $h $T $thrm ()))
                ($ok (if (== (bc:fixed? $args) True) ok (bc:premises $env $d $k $args))))
           (: $pf $thrm))
         (empty)))))
;; (NoCases) in &kb turns the case split off (run.py --no-cases: the v5 setting).
(= (bc:cases-off?) (if (== (collapse (match &kb (NoCases) x)) ()) False True))
(= (bc:case-rules $env)
   (let $hd (superpose (Flex meg_or ex))
     (match &kb (Rule $hd $c $i $n $C $T)
       (if (bc:allowed $i $n)
           (if (== (bc:premise-in-env? $env $T) True) (: $n $T) (empty))
           (empty)))))
;; Does some proof premise of rule type $T match a hypothesis?
(= (bc:premise-in-env? $env $T)
   (case (bc:kind $T)
     ((Arrow (let (-> $A $B) $T
               (if (== (bc:env-has? $env $A) True) True (bc:premise-in-env? $env $B))))
      (Pi (let (∀ (: $x $A) $B) $T
            (if (== (bc:type? $A) True) (bc:premise-in-env? $env $B)
              (if (== (bc:env-has? $env $A) True) True (bc:premise-in-env? $env $B)))))
      ($o False))))
(= (bc:first-proof-premise $T)
   (case (bc:kind $T)
     ((Arrow (let (-> $A $B) $T $A))
      (Pi (let (∀ (: $x $A) $B) $T (if (== (bc:type? $A) True) (bc:first-proof-premise $B) $A)))
      ($o NoPremise))))
(= (bc:env-has? $env $P)
   (if (== $P NoPremise) False
    (if (bc:var? $P) False        ; a bare premise (orIL's A) matches anything: not a case split
     (if (== (collapse (let $e (superpose $env) (let (: $h $A) $e (let $A $P x)))) ()) False True))))

;; Hints: with (HintMode) in &kb, only lemmas with a (Hint name) atom are used
;; as rules; definitions and hypotheses are always available.
(= (bc:allowed $i $n) (if (bc:before $i) (bc:hinted $n) False))
(= (bc:hinted $n)
   (if (== (collapse (match &kb (HintMode) x)) ()) True
     (if (== (collapse (match &kb (Hint $n) x)) ()) False True)))
(= (bc:set-hints $names)
   (let* (($old (collapse (match &kb (Hint $x) (remove-atom &kb (Hint $x)))))
          ($mode (collapse (match &kb (HintMode) (remove-atom &kb (HintMode)))))
          ($on (add-atom &kb (HintMode))))
     (bc:add-hints $names)))
(= (bc:hints-off)
   (let $mode (collapse (match &kb (HintMode) (remove-atom &kb (HintMode)))) ok))
(= (bc:add-hints $l)
   (if (== $l ()) ok
     (let* (($h (car-atom $l)) ($x (add-atom &kb (Hint $h))))   ; add-atom does not evaluate
       (bc:add-hints (cdr-atom $l)))))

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
(= (bc:fuel-left) (match &kb (Fuel $n) (if (> $n 0) ok (empty))))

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
          ((: $h $T) (bc:heads $env $thrm
                       (if (== (bc:args-unfoldable? $k $thrm) True) (bc:costs-specific) (bc:costs)) $k))
          (($pf $args) (bc:peel $h $T $thrm ()))
          ($ok (if (== (bc:fixed? $args) True) ok (bc:premises $env $d $k $args))))
     (: $pf $thrm)))
;; eq is a definition, so the argument unfold below skips its goals, yet lemmas
;; conclude eq goals of the unfolded arguments (mul_nat_0R: mul_nat x 0 is
;; nat_primrec 0 .. 0, nat_primrec_0's form).  At the top goal, and only eq
;; lemmas applied to the unfolded goal: a full search below it spent the
;; budget of eq theorems the plain rules prove.
(= (bc:goal $env $d $k $prf $thrm)
   (if (== (bc:eq-unfoldable? $k $thrm) True)
       (let* (($as (bc:unfold-args (cdr-atom $thrm)))
              ($g2 (cons-atom eq $as))
              ($fuel (bc:fuel-left))
              ($cs (bc:costs-specific)) ($c (superpose $cs))
              ((: $h $T) (match &kb (Rule eq $c $i $n $C $T)    ; eq lemmas only (peel: lazy δ)
                           (if (bc:allowed $i $n) (: $n $T) (empty))))
              (($pf $args) (bc:peel $h $T $g2 ()))
              ($ok (if (== (bc:fixed? $args) True) ok (bc:premises $env $d $k $args))))
         (: $pf $thrm))
       (empty)))
(= (bc:eq-unfoldable? $k $thrm)
   (if (== (bc:kind $thrm) App)
       (if (== (bc:head $thrm) eq) (== $k (bc:root-k)) False)
       False))
(= (bc:goal $env $d $k $prf $thrm)
   (let* (($g2 (bc:unfold $thrm))
          ($bv (bc:var-list (bc:binders $g2)))
          ((: $p $G) (bc $env $d $k (: $prf $g2))))
     (bc:alpha $d $bv (: $p $thrm))))

;; A hypothesis that is the goal up to unfolding one argument, on either side
;; (z ∈ binintersect X Y closes z ∈ Sep X (λ v. In v Y), the premise of SepE).
;; Conversion: the proof is the hypothesis.  At any depth, and free; binders
;; opened by the unfold may only be renamed (bc:alpha).
(= (bc:goal $env $d $k $prf $thrm)
   (if (== (bc:kind $thrm) App)
       (let* (($e (superpose $env)) ((: $h $U) $e))
         (if (== (bc:kind $U) App)
             (if (== (car-atom $U) (car-atom $thrm))
                 (superpose
                   ((let* (($U2 (cons-atom (car-atom $U) (bc:unfold-args (cdr-atom $U))))
                           ($bv (bc:var-list (bc:binders $U2))))
                      (let $U2 $thrm (bc:alpha $d $bv (: $h $thrm))))
                    (let* (($G2 (cons-atom (car-atom $thrm) (bc:unfold-args (cdr-atom $thrm))))
                           ($bv (bc:var-list (bc:binders $G2))))
                      (let $G2 $U (bc:alpha $d $bv (: $h $thrm))))))
                 (empty))
             (empty)))
       (empty)))

;; Ex falso, with hints only: prove meg_False (= ∀ P. P) one level deeper and
;; apply it to the goal.  Without hints, rules ending in False are never
;; offered for other goals (they would fit every goal).
(= (bc:goal $env $d $k $prf $thrm)
   (if (== (collapse (match &kb (HintMode) x)) ()) (empty)
     (if (== $thrm meg_False) (empty)
       (let* (((S $k1) $k)
              ((: $p $F) (bc $env $d $k1 (: $q meg_False))))
         (: ($p (: $thrm Prop)) $thrm)))))

;; Unfolding a goal opens the binders inside the definition to variables;
;; unification may rename them (α) but not instantiate them: a bound
;; variable unified with an outside term changes the proposition (PNoLe
;; with its arguments swapped matched PNoLe the other way round).  So each
;; binder variable must still be a variable, or the eigenvariable of a later
;; intro, after the proof.  Two binders may get the same name: binders in
;; separate scopes, such as the two (λ y. In y x) of SNoLe x x, are both _b1.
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
           (bc:distinct-binders? $d $r)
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
;; Chaining rules (see bc:chain?): after the apply and unfold steps, before
;; unfolding an argument (SNoS_I2 needs SNoS_I before SNoS_ is unfolded).
(= (bc:goal $env $d $k $prf $thrm)
   (let* (($fuel (bc:fuel-left))   ; the goal was counted by the apply clause
          ($h0 (bc:head $thrm)) ($cs (bc:costs-chain)) ($c (superpose $cs))
          ((: $h $T) (match &kb (Rule $h0 $c $i $n $thrm $T)
                       (if (bc:allowed $i $n) (: $n $T) (empty))))
          (($pf $args) (bc:peel $h $T $thrm ()))
          ($ok (if (== (bc:fixed? $args) True) ok (bc:premises $env $d $k $args))))
     (: $pf $thrm)))
;; A goal whose head is not a definition (In, eq, ...): unfold one definition
;; at the head of an argument instead, as (In x (Sing x)) -> (In x (UPair x x)).
;; Only at the top goal of a deepening round (depth bound = (RootK k) in &kb):
;; tried at every subgoal, it spent the goal budget of theorems the plain rules prove.
(= (bc:goal $env $d $k $prf $thrm)
   (if (== (bc:args-unfoldable? $k $thrm) True)
       (let* (($as (bc:unfold-args (cdr-atom $thrm)))
              ($g2 (cons-atom (car-atom $thrm) $as))
              ($bv (bc:var-list (bc:binders $g2)))
              ((: $p $G) (bc $env $d $k (: $prf $g2))))
         (bc:alpha $d $bv (: $p $thrm)))
       (empty)))
(= (bc:args-unfoldable? $k $thrm)
   (if (== (bc:kind $thrm) App)
       (if (== $k (bc:root-k))
           (== (let $hd (bc:head $thrm) (collapse (match &kb (Def $i $hd $b) x))) ())
           False)
       False))
;; At such a goal the generic rules, whose conclusion (In $x $Y) fits every
;; In goal, come after the unfold: before it they spent the whole budget of
;; famunionI, which the unfold (famunion -> Union (Repl ..)) turns into
;; UnionI + ReplI.
(= (bc:goal $env $d $k $prf $thrm)
   (if (== (bc:args-unfoldable? $k $thrm) True)
       (let* (($fuel (bc:fuel-left))   ; the goal was counted by the apply clause
              ($h0 (bc:head $thrm)) ($cs (bc:costs-generic)) ($c (superpose $cs))
              ((: $h $T) (match &kb (Rule $h0 $c $i $n $thrm $T)
                           (if (bc:allowed $i $n) (: $n $T) (empty))))
              (($pf $args) (bc:peel $h $T $thrm ()))
              ($ok (if (== (bc:fixed? $args) True) ok (bc:premises $env $d $k $args))))
         (: $pf $thrm))
       (empty)))
;; Rewriting with an equation lemma, with (Rewrite) in &kb (run.py --rewrite;
;; meant with hints: every eq lemma fits some subterm).  eq is
;; Leibniz: (eq T a b) = ∀ Q. Q a b -> Q b a.  A subterm s of the goal M(s)
;; that is an instance of the lemma's a: with Q := λ u v. M(v) the lemma maps
;; M(b) to M(a), so the new goal is M(b); an instance of b: Q := λ u v. M(u)
;; maps M(a) to M(b).  mul_nat_1R: x * 1 = x -> x + x * 0 = x (mul_nat_SR)
;; -> x + 0 = x (mul_nat_0R), closed by add_nat_0R.  One depth step.
(= (bc:goal $env $d (S $k) $prf $thrm)
   (if (== (collapse (match &kb (Rewrite) x)) ()) (empty)
     ;; a goal with metavariables could unify into a cyclic term (no occurs check)
     (if (> (bc:nvars $thrm) 0) (empty)
     (let* (($fuel (bc:tick))
            ($cs (bc:costs-specific)) ($c (superpose $cs))
            ((: $h $T) (match &kb (Rule eq $c $i $n $C $T)
                         (if (bc:allowed $i $n) (: $n $T) (empty))))
            (($pf $args) (bc:peel $h $T (eq $Ty $a $b) ()))
            ($dir (superpose (ab ba)))
            (($from $to) (if (== $dir ab) ($a $b) ($b $a)))
            ($ok1 (if (bc:var? $from) (empty) ok))
            ($s (bc:sub $thrm))
            ($ok2 (let $from $s ok))
            ($ok3 (if (== (bc:nvars $to) 0) ok (empty)))
            ($G2 (bc:replace $s $to $thrm))
            ($ok4 (if (== $G2 $thrm) (empty) ok))
            ($u (bc:fresh)) ($v (bc:fresh))
            ($Q (if (== $dir ab)
                    (λ (: $u $Ty) (λ (: $v $Ty) (bc:replace $s $v $thrm)))
                    (λ (: $u $Ty) (λ (: $v $Ty) (bc:replace $s $u $thrm)))))
            ($ok5 (if (== (bc:fixed? $args) True) ok (bc:args $env $d $k $args)))
            ((: $p2 $G3) (bc $env $d $k (: $prf2 $G2))))
       (: (($pf (: $Q (-> $Ty (-> $Ty Prop)))) (: $p2 $G2)) $thrm)))))
;; Each subterm (an application) of $t, nondeterministically.
(= (bc:sub $t) (if (== (get-metatype $t) Expression) (if (== $t ()) (empty) $t) (empty)))
(= (bc:sub $t)
   (if (== (get-metatype $t) Expression)
       (if (== $t ()) (empty) (let $e (bc:elem $t) (bc:sub $e)))
       (empty)))
(= (bc:elem $t) (if (== $t ()) (empty) (car-atom $t)))
(= (bc:elem $t) (if (== $t ()) (empty) (bc:elem (cdr-atom $t))))
;; Rules whose conclusion has an inner (P x) pattern (HoRule, see bc:add),
;; matched through bc:ho-unify: last of all, and only at the top goal of a
;; round, with hints only (without, every such rule of the library fits), with
;; premises closed by hypotheses only.  Among the ordinary rules, or
;; with a full search below, these head-only matches spent the budget (PNoEq_tra_:
;; 1231 goals before, none in 12000).
(= (bc:goal $env $d $k $prf $thrm)
   (if (== (bc:root-hinted? $k) True)
       (let* (($fuel (bc:fuel-left))
              ($h0 (bc:head $thrm)) ($cs (bc:costs)) ($c (superpose $cs))
              ((: $h $T) (match &kb (HoRule $h0 $c $i $n $C $T)
                           (if (bc:allowed $i $n)
                               (if (== (collapse (let $C $thrm x)) ()) (: $n $T) (empty))
                               (empty))))
              (($pf $args) (bc:peel $h $T $thrm ()))
              ;; premises only from hypotheses and free steps (depth bound Z): SepE's
              ;; z ∈ Sep X P comes straight from a hypothesis; deeper premises
              ;; spent the round's budget
              ($ok (if (== (bc:fixed? $args) True) ok (bc:premises $env $d (S Z) $args))))
         (: $pf $thrm))
       (empty)))
(= (bc:root-hinted? $k)
   (if (== $k (bc:root-k)) (if (== (collapse (match &kb (HintMode) x)) ()) False True) False))
(= (bc:root-k) (match &kb (RootK $k) $k))
(= (bc:set-root-k $k)
   (let $gone (collapse (match &kb (RootK $x) (remove-atom &kb (RootK $x))))
     (add-atom &kb (RootK $k))))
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
;; (In $x $Y), which fits every goal of its head, after the others (odd
;; costs; at a goal whose arguments may be unfolded, after that unfold).
;; (Space matches come in no fixed order, so the order is by query.)
(= (bc:load $lib)
   (let $n (collapse (match $lib (Order $i $name $kind) (bc:load-one $lib $i $name $kind)))
     (size-atom $n)))
;; Generic rules (a conclusion with at most one symbol) have odd costs.
(= (bc:costs) (0 2 4 6 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39))
(= (bc:costs-specific) (0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30 32 34 36 38))
(= (bc:costs-generic) (9 11 13 15 17 19 21 23 25 27 29 31 33 35 37 39))
(= (bc:costs-chain) (100 102 104 106 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 123 124 125 126 127 128 129 130 131 132 133 134 135 136 137 138 139))
(= (bc:cost $R $C)
   (let* (($p (bc:npremises $R)) ($c (bc:nsyms $C)))
     (+ (* 2 (if (> $p 15) 15 $p)) (if (<= $c 1) 9 0))))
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
     (let* (($B2 (bc:eta $B)) ($d (add-atom &kb (Def $i $name $B2))))
       (match $lib (: $B $T) (bc:add $i $name $T)))))
(= (bc:add $i $name $T)
   (if (== (bc:type? $T) True)
       (add-atom &kb (Const $i $name $T))
       (let* (($R (bc:eta (bc:open $T)))
              ($C (bc:concls-of (bc:conclusion $R))) ($h (bc:head $C))
              ($cost0 (bc:cost $R $C))
              ($cost (if (== (bc:chain? $R $C) True) (+ 100 $cost0) $cost0)))
         (let $r (add-atom &kb (Rule $h $cost $i $name $C $R))  ; add-atom does not evaluate
           (if (== (bc:inner-flex? $C) True) (add-atom &kb (HoRule $h $cost $i $name $C $R)) $r)))))
;; Does a conclusion contain (P a ..), P a variable, below its top?  Such a rule
;; (SepE: meg_and (In x X) (P x)) only unifies with a goal through bc:ho-unify,
;; so it is also looked up by its head alone (HoRule).
(= (bc:inner-flex? $C)
   (if (== (get-metatype $C) Expression)
       (if (== $C ()) False (bc:inner-flex-list? (cdr-atom $C)))
       False))
(= (bc:inner-flex-list? $l)
   (if (== $l ()) False
     (let $a (car-atom $l)
       (if (== (bc:flex-app? $a) True) True
         (if (== (bc:inner-flex? $a) True) True (bc:inner-flex-list? (cdr-atom $l)))))))
(= (bc:flex-app? $a)
   (if (== (get-metatype $a) Expression)
       (if (== $a ()) False (bc:var? (car-atom $a)))
       False))
;; A chaining rule (Subq_tra, eq_i_tra, ...): a premise with the conclusion's
;; head and, as a direct argument, a variable the conclusion does not fix: the middle set M
;; of Subq A M -> Subq M B -> Subq A B.  Every rule of that head fits such a
;; premise, so these rules come after unfolding the goal (cost + 100).
(= (bc:chain? $R $C)
   (let $h (bc:head $C)
     (if (== $h Flex) False (bc:chain-prem? $R $h (bc:vars $C)))))
(= (bc:chain-prem? $T $h $cv)
   (case (bc:kind $T)
     ((Arrow (let (-> $A $B) $T
               (if (== (bc:chain-one? $A $h $cv) True) True (bc:chain-prem? $B $h $cv))))
      (Pi (let (∀ (: $x $A) $B) $T
            (if (== (bc:type? $A) True) (bc:chain-prem? $B $h $cv)
              (if (== (bc:chain-one? $A $h $cv) True) True (bc:chain-prem? $B $h $cv)))))
      ($o False))))
(= (bc:chain-one? $A $h $cv)
   (if (== (bc:head $A) $h)
       (if (== (bc:kind $A) App) (bc:some-new? (bc:var-list (cdr-atom $A)) $cv) False)
       False))
(= (bc:some-new? $vs $cv)
   (if (== $vs ()) False
     (if (== (bc:memq (car-atom $vs) $cv) True) (bc:some-new? (cdr-atom $vs) $cv) True)))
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
