/-! # fv_expr_constfold_20
Verified arithmetic expression evaluator and constant-folding soundness #20.
-/
inductive Expr_20 where
  | lit : Nat → Expr_20
  | add : Expr_20 → Expr_20 → Expr_20
  | mul : Expr_20 → Expr_20 → Expr_20

def eval_20 : Expr_20 → Nat
  | .lit n => n
  | .add a b => eval_20 a + eval_20 b
  | .mul a b => eval_20 a * eval_20 b

def fold_20 : Expr_20 → Expr_20
  | .lit n => .lit n
  | .add a b =>
    match fold_20 a, fold_20 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_20 a, fold_20 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_20_sound (e : Expr_20) : eval_20 (fold_20 e) = eval_20 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_20, eval_20]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_20]
  | mul a b iha ihb =>
    dsimp [fold_20, eval_20]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_20] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
