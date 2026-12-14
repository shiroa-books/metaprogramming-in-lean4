#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "15. Syntax", is-chapter: true)

```lean
import Lean
import Lean.Parser.Syntax
import Batteries.Util.ExtendedBinder

open Lean Elab Command Term
```

== 1. <section>

```lean
namespace a
  scoped notation:71 lhs:50 " 💀 " rhs:72 => lhs - rhs

  #guard 5 * 8 💀 4 = 20
  #guard 8 💀 6 💀 1 = 1
end a

namespace b
  set_option quotPrecheck false
  scoped infixl:71 " 💀 " => fun lhs rhs => lhs - rhs

  #guard 5 * 8 💀 4 = 20
  #guard 8 💀 6 💀 1 = 1
end b

namespace c
  scoped syntax:71 term:50 " 💀 " term:72 : term
  scoped macro_rules | `($l:term 💀 $r:term) => `($l - $r)

  #guard 5 * 8 💀 4 = 20
  #guard 8 💀 6 💀 1 = 1
end c
```

== 2. <section-1>

```lean
syntax "good" "morning" : term
syntax "hello" : command
syntax "yellow" : tactic

-- Note: the following are highlighted in red, however that's just because we haven't implemented the semantics ("elaboration function") yet - the syntax parsing stage works.

/-
info: elaboration function for `termGoodMorning` has not been implemented
  good morning
-/
#check_failure good morning

/- error: elaboration function for `commandHello` has not been implemented -/
hello -- the syntax parsing stage works

/- error: Tactic `tacticYellow` has not been implemented -/
example : 2 + 2 = 4 := by
  yellow -- the syntax parsing stage works

/- info: Unknown identifier `yellow` -/
#check_failure yellow
```

== 3. <section-2>

```lean
syntax (name := colors) (("blue"+) <|> ("red"+)) num : command

@[command_elab colors]
def elabColors : CommandElab := fun _stx => Lean.logInfo "success!"

/- info: success! -/
blue blue 443

/- info: success! -/
red red red 4
```

== 4. <section-3>

```lean
syntax (name := help) "#better_help" "option" (ident)? : command

@[command_elab help]
def elabHelp : CommandElab := fun _stx => Lean.logInfo "success!"

/- info: success! -/
#better_help option

/- info: success! -/
#better_help option pp.r

/- info: success! -/
#better_help option some.other.name
```

== 5. <section-4>

```lean
-- Note: Batteries has to be in dependencies of your project for this to work.
syntax (name := bigsumin) "∑ " Batteries.ExtendedBinder.extBinder "in " term "," term : term

@[term_elab bigsumin]
def elabSum : TermElab := fun _stx _tp =>
  return mkNatLit 666

#guard (∑ x in { 1, 2, 3 }, x^2) = 666

def hi := (∑ x in { "apple", "banana", "cherry" }, x.length) + 1
#guard hi = 667
```
