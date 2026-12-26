/-! # fv_expr_constfold_16
Verified arithmetic expression evaluator and constant-folding soundness #16.
-/
inductive Expr_16 where
  | lit : Nat → Expr_16
  | add : Expr_16 → Expr_16 → Expr_16
  | mul : Expr_16 → Expr_16 → Expr_16

def eval_16 : Expr_16 → Nat
  | .lit n => n
  | .add a b => eval_16 a + eval_16 b
  | .mul a b => eval_16 a * eval_16 b

def fold_16 : Expr_16 → Expr_16
  | .lit n => .lit n
  | .add a b =>
    match fold_16 a, fold_16 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_16 a, fold_16 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_16_sound (e : Expr_16) : eval_16 (fold_16 e) = eval_16 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_16, eval_16]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_16]
  | mul a b iha ihb =>
    dsimp [fold_16, eval_16]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_16] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
