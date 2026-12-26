/-! # fv_expr_constfold_21
Verified arithmetic expression evaluator and constant-folding soundness #21.
-/
inductive Expr_21 where
  | lit : Nat → Expr_21
  | add : Expr_21 → Expr_21 → Expr_21
  | mul : Expr_21 → Expr_21 → Expr_21

def eval_21 : Expr_21 → Nat
  | .lit n => n
  | .add a b => eval_21 a + eval_21 b
  | .mul a b => eval_21 a * eval_21 b

def fold_21 : Expr_21 → Expr_21
  | .lit n => .lit n
  | .add a b =>
    match fold_21 a, fold_21 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_21 a, fold_21 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_21_sound (e : Expr_21) : eval_21 (fold_21 e) = eval_21 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_21, eval_21]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_21]
  | mul a b iha ihb =>
    dsimp [fold_21, eval_21]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_21] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
