/-! # fv_expr_constfold_15
Verified arithmetic expression evaluator and constant-folding soundness #15.
-/
inductive Expr_15 where
  | lit : Nat → Expr_15
  | add : Expr_15 → Expr_15 → Expr_15
  | mul : Expr_15 → Expr_15 → Expr_15

def eval_15 : Expr_15 → Nat
  | .lit n => n
  | .add a b => eval_15 a + eval_15 b
  | .mul a b => eval_15 a * eval_15 b

def fold_15 : Expr_15 → Expr_15
  | .lit n => .lit n
  | .add a b =>
    match fold_15 a, fold_15 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_15 a, fold_15 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_15_sound (e : Expr_15) : eval_15 (fold_15 e) = eval_15 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_15, eval_15]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_15]
  | mul a b iha ihb =>
    dsimp [fold_15, eval_15]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_15] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
