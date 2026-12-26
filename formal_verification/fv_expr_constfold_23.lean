/-! # fv_expr_constfold_23
Verified arithmetic expression evaluator and constant-folding soundness #23.
-/
inductive Expr_23 where
  | lit : Nat → Expr_23
  | add : Expr_23 → Expr_23 → Expr_23
  | mul : Expr_23 → Expr_23 → Expr_23

def eval_23 : Expr_23 → Nat
  | .lit n => n
  | .add a b => eval_23 a + eval_23 b
  | .mul a b => eval_23 a * eval_23 b

def fold_23 : Expr_23 → Expr_23
  | .lit n => .lit n
  | .add a b =>
    match fold_23 a, fold_23 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_23 a, fold_23 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_23_sound (e : Expr_23) : eval_23 (fold_23 e) = eval_23 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_23, eval_23]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_23]
  | mul a b iha ihb =>
    dsimp [fold_23, eval_23]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_23] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
