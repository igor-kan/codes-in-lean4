/-! # fv_expr_constfold_09
Verified arithmetic expression evaluator and constant-folding soundness #9.
-/
inductive Expr_9 where
  | lit : Nat → Expr_9
  | add : Expr_9 → Expr_9 → Expr_9
  | mul : Expr_9 → Expr_9 → Expr_9

def eval_9 : Expr_9 → Nat
  | .lit n => n
  | .add a b => eval_9 a + eval_9 b
  | .mul a b => eval_9 a * eval_9 b

def fold_9 : Expr_9 → Expr_9
  | .lit n => .lit n
  | .add a b =>
    match fold_9 a, fold_9 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_9 a, fold_9 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_9_sound (e : Expr_9) : eval_9 (fold_9 e) = eval_9 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_9, eval_9]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_9]
  | mul a b iha ihb =>
    dsimp [fold_9, eval_9]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_9] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
