/-! # fv_expr_constfold_12
Verified arithmetic expression evaluator and constant-folding soundness #12.
-/
inductive Expr_12 where
  | lit : Nat → Expr_12
  | add : Expr_12 → Expr_12 → Expr_12
  | mul : Expr_12 → Expr_12 → Expr_12

def eval_12 : Expr_12 → Nat
  | .lit n => n
  | .add a b => eval_12 a + eval_12 b
  | .mul a b => eval_12 a * eval_12 b

def fold_12 : Expr_12 → Expr_12
  | .lit n => .lit n
  | .add a b =>
    match fold_12 a, fold_12 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_12 a, fold_12 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_12_sound (e : Expr_12) : eval_12 (fold_12 e) = eval_12 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_12, eval_12]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_12]
  | mul a b iha ihb =>
    dsimp [fold_12, eval_12]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_12] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
