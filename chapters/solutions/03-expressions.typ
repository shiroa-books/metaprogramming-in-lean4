#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "13. Expressions", is-chapter: true)

```lean
import Lean
open Lean Meta
```

= 13.1. Expressions: Solutions <expressions-solutions>

== 13.1.1. 1. <section>

```lean
def one : Expr :=
  Expr.app (Expr.app (Expr.const `Nat.add []) (mkNatLit 1)) (mkNatLit 2)

elab "one" : term => return one

/- info: Nat.add 1 2 : Nat -/
#check one

#guard one = 3
```

== 13.1.2. 2. <section-1>

```lean
def two : Expr :=
  Lean.mkAppN (Expr.const `Nat.add []) #[mkNatLit 1, mkNatLit 2]

elab "two" : term => return two

/- info: Nat.add 1 2 : Nat -/
#check two

#guard two = 3
```

== 13.1.3. 3. <section-2>

```lean
def three : Expr :=
  Expr.lam `x (Expr.const `Nat [])
  (Lean.mkAppN (Expr.const `Nat.add []) #[Lean.mkNatLit 1, Expr.bvar 0])
  BinderInfo.default

elab "three" : term => return three

/- info: fun x => Nat.add 1 x : Nat → Nat -/
#check three

#guard three 6 = 7
```

== 13.1.4. 4. <section-3>

```lean
def four : Expr :=
  Expr.lam `a (Expr.const `Nat [])
  (
    Expr.lam `b (Expr.const `Nat [])
    (
      Expr.lam `c (Expr.const `Nat [])
      (
        Lean.mkAppN
        (Expr.const `Nat.add [])
        #[
          (Lean.mkAppN (Expr.const `Nat.mul []) #[Expr.bvar 1, Expr.bvar 2]),
          (Expr.bvar 0)
        ]
      )
      BinderInfo.default
    )
    BinderInfo.default
  )
  BinderInfo.default

elab "four" : term => return four

set_option pp.fieldNotation false in

/- info: fun a b c => Nat.add (Nat.mul b a) c : Nat → Nat → Nat → Nat -/
#check four

#guard four 666 1 2 = 668
```

== 13.1.5. 5. <section-4>

```lean
def five :=
  Expr.lam `x (Expr.const `Nat [])
  (
    Expr.lam `y (Expr.const `Nat [])
    (Lean.mkAppN (Expr.const `Nat.add []) #[Expr.bvar 1, Expr.bvar 0])
    BinderInfo.default
  )
  BinderInfo.default

elab "five" : term => return five

set_option pp.fieldNotation false in

/- info: fun x y => Nat.add x y : Nat → Nat → Nat -/
#check five

#guard five 4 5 = 9
```

== 13.1.6. 6. <section-5>

```lean
def six :=
  Expr.lam `x (Expr.const `String [])
  (Lean.mkAppN (Expr.const `String.append []) #[Lean.mkStrLit "Hello, ", Expr.bvar 0])
  BinderInfo.default

elab "six" : term => return six

set_option pp.fieldNotation false in

/- info: fun x => String.append "Hello, " x : String → String -/
#check six

#guard six "world" = "Hello, world"
```

== 13.1.7. 7. <section-6>

```lean
def seven : Expr :=
  Expr.forallE `x (Expr.sort Lean.Level.zero)
  (Expr.app (Expr.app (Expr.const `And []) (Expr.bvar 0)) (Expr.bvar 0))
  BinderInfo.default

elab "seven" : term => return seven

/- info: ∀ (x : Prop), x ∧ x : Prop -/
#check seven

/- info: ∀ (x : Prop), x ∧ x -/
#reduce seven
```

== 13.1.8. 8. <section-7>

```lean
def eight : Expr :=
  Expr.forallE `notUsed
  (Expr.const `Nat []) (Expr.const `String [])
  BinderInfo.default

elab "eight" : term => return eight

/- info: Nat → String : Type -/
#check eight

/- info: Nat → String -/
#reduce eight
```

== 13.1.9. 9. <section-8>

```lean
def nine : Expr :=
  Expr.lam `p (Expr.sort Lean.Level.zero)
  (
    Expr.lam `hP (Expr.bvar 0)
    (Expr.bvar 0)
    BinderInfo.default
  )
  BinderInfo.default

elab "nine" : term => return nine

/- info: fun p hP => hP : ∀ (p : Prop), p → p -/
#check nine

/- info: fun p hP => hP -/
#reduce nine
```

== 13.1.10. 10. <section-9>

```lean
def ten : Expr :=
  Expr.sort (Nat.toLevel 7)

elab "ten" : term => return ten

/- info: Type 6 : Type 7 -/
#check ten

/- info: Type 6 -/
#reduce ten
```
