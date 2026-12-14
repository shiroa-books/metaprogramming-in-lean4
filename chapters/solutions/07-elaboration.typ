#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "16. Elaboration", is-chapter: true)

```lean
import Lean
open Lean Elab Command Term Meta
```

== 1. <section>

```lean
elab n:term "♥" a:"♥"? b:"♥"? : term => do
  let nExpr : Expr ← elabTermEnsuringType n (mkConst `Nat)
  if let some _ := a then
    if let some _ := b then
      return Expr.app (Expr.app (Expr.const `Nat.add []) nExpr) (mkNatLit 3)
    else
      return Expr.app (Expr.app (Expr.const `Nat.add []) nExpr) (mkNatLit 2)
  else
    return Expr.app (Expr.app (Expr.const `Nat.add []) nExpr) (mkNatLit 1)

#guard 7 ♥ = 8
#guard 7 ♥♥ = 9
#guard 7 ♥♥♥ = 10
```

== 2. <section-1>

```lean
-- a) using `syntax` + `@[command_elab alias] def elabOurAlias : CommandElab`
syntax (name := aliasA) (docComment)? "aliasA " ident " ← " ident* : command

@[command_elab «aliasA»]
def elabOurAlias : CommandElab := λ stx =>
  match stx with
  | `(aliasA $_x:ident ← $ys:ident*) =>
    for y in ys do
      Lean.logInfo y
  | _ =>
    throwUnsupportedSyntax

/-
info: d.d
---
info: w.w
---
info: nnn
-/
aliasA hi.hello ← d.d w.w nnn

-- b) using `syntax` + `elab_rules`.
syntax (name := aliasB) (docComment)? "aliasB " ident " ← " ident* : command

elab_rules : command
  | `(command | aliasB $_m:ident ← $ys:ident*) =>
    for y in ys do
      Lean.logInfo y

/-
info: d.d
---
info: w.w
---
info: nnn
-/
aliasB hi.hello ← d.d w.w nnn

-- c) using `elab`
elab "aliasC " _x:ident " ← " ys:ident* : command =>
  for y in ys do
    Lean.logInfo y

/-
info: d.d
---
info: w.w
---
info: nnn
-/
aliasC hi.hello ← d.d w.w nnn
```

== 3. <section-2>

```lean
open Parser.Tactic

-- a) using `syntax` + `@[tactic nthRewrite] def elabNthRewrite : Lean.Elab.Tactic.Tactic`.
syntax (name := nthRewriteA) "nth_rewriteA " (config)? num rwRuleSeq (ppSpace location)? : tactic

@[tactic nthRewriteA] def elabNthRewrite : Lean.Elab.Tactic.Tactic := fun stx => do
  match stx with
  | `(tactic| nth_rewriteA $[$_cfg]? $_n $_rules $_loc) =>
    Lean.logInfo "rewrite location!"
  | `(tactic| nth_rewriteA $[$_cfg]? $_n $_rules) =>
    Lean.logInfo "rewrite target!"
  | _ =>
    throwUnsupportedSyntax

-- b) using `syntax` + `elab_rules`.
syntax (name := nthRewriteB) "nth_rewriteB " (config)? num rwRuleSeq (ppSpace location)? : tactic

elab_rules (kind := nthRewriteB) : tactic
  | `(tactic| nth_rewriteB $[$_cfg]? $_n $_rules $_loc) =>
    Lean.logInfo "rewrite location!"
  | `(tactic| nth_rewriteB $[$_cfg]? $_n $_rules) =>
    Lean.logInfo "rewrite target!"

-- c) using `elab`.
elab "nth_rewriteC " (config)? num rwRuleSeq loc:(ppSpace location)? : tactic =>
  if let some _ := loc then
    Lean.logInfo "rewrite location!"
  else
    Lean.logInfo "rewrite target!"

/-
info: rewrite location!
---
info: rewrite target!
-/
example : 2 + 2 = 4 := by
  nth_rewriteC 2 [← add_zero] at h
  nth_rewriteC 2 [← add_zero]
  rfl
```
