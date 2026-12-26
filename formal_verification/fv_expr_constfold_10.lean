/-! # fv_expr_constfold_10
Verified arithmetic expression evaluator and constant-folding soundness #10.
-/
inductive Expr_10 where
  | lit : Nat → Expr_10
  | add : Expr_10 → Expr_10 → Expr_10
  | mul : Expr_10 → Expr_10 → Expr_10

def eval_10 : Expr_10 → Nat
  | .lit n => n
  | .add a b => eval_10 a + eval_10 b
  | .mul a b => eval_10 a * eval_10 b

def fold_10 : Expr_10 → Expr_10
  | .lit n => .lit n
  | .add a b =>
    match fold_10 a, fold_10 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_10 a, fold_10 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_10_sound (e : Expr_10) : eval_10 (fold_10 e) = eval_10 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_10, eval_10]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_10]
  | mul a b iha ihb =>
    dsimp [fold_10, eval_10]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_10] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
