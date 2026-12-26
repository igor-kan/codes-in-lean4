/-! # fv_expr_constfold_08
Verified arithmetic expression evaluator and constant-folding soundness #8.
-/
inductive Expr_8 where
  | lit : Nat → Expr_8
  | add : Expr_8 → Expr_8 → Expr_8
  | mul : Expr_8 → Expr_8 → Expr_8

def eval_8 : Expr_8 → Nat
  | .lit n => n
  | .add a b => eval_8 a + eval_8 b
  | .mul a b => eval_8 a * eval_8 b

def fold_8 : Expr_8 → Expr_8
  | .lit n => .lit n
  | .add a b =>
    match fold_8 a, fold_8 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_8 a, fold_8 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_8_sound (e : Expr_8) : eval_8 (fold_8 e) = eval_8 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_8, eval_8]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_8]
  | mul a b iha ihb =>
    dsimp [fold_8, eval_8]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_8] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
