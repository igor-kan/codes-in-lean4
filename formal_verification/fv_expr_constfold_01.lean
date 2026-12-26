/-! # fv_expr_constfold_01
Verified arithmetic expression evaluator and constant-folding soundness #1.
-/
inductive Expr_1 where
  | lit : Nat → Expr_1
  | add : Expr_1 → Expr_1 → Expr_1
  | mul : Expr_1 → Expr_1 → Expr_1

def eval_1 : Expr_1 → Nat
  | .lit n => n
  | .add a b => eval_1 a + eval_1 b
  | .mul a b => eval_1 a * eval_1 b

def fold_1 : Expr_1 → Expr_1
  | .lit n => .lit n
  | .add a b =>
    match fold_1 a, fold_1 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_1 a, fold_1 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_1_sound (e : Expr_1) : eval_1 (fold_1 e) = eval_1 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_1, eval_1]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_1]
  | mul a b iha ihb =>
    dsimp [fold_1, eval_1]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_1] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
