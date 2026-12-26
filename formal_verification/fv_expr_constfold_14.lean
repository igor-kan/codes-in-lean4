/-! # fv_expr_constfold_14
Verified arithmetic expression evaluator and constant-folding soundness #14.
-/
inductive Expr_14 where
  | lit : Nat → Expr_14
  | add : Expr_14 → Expr_14 → Expr_14
  | mul : Expr_14 → Expr_14 → Expr_14

def eval_14 : Expr_14 → Nat
  | .lit n => n
  | .add a b => eval_14 a + eval_14 b
  | .mul a b => eval_14 a * eval_14 b

def fold_14 : Expr_14 → Expr_14
  | .lit n => .lit n
  | .add a b =>
    match fold_14 a, fold_14 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_14 a, fold_14 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_14_sound (e : Expr_14) : eval_14 (fold_14 e) = eval_14 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_14, eval_14]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_14]
  | mul a b iha ihb =>
    dsimp [fold_14, eval_14]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_14] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
