/-! # fv_expr_constfold_05
Verified arithmetic expression evaluator and constant-folding soundness #5.
-/
inductive Expr_5 where
  | lit : Nat → Expr_5
  | add : Expr_5 → Expr_5 → Expr_5
  | mul : Expr_5 → Expr_5 → Expr_5

def eval_5 : Expr_5 → Nat
  | .lit n => n
  | .add a b => eval_5 a + eval_5 b
  | .mul a b => eval_5 a * eval_5 b

def fold_5 : Expr_5 → Expr_5
  | .lit n => .lit n
  | .add a b =>
    match fold_5 a, fold_5 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_5 a, fold_5 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_5_sound (e : Expr_5) : eval_5 (fold_5 e) = eval_5 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_5, eval_5]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_5]
  | mul a b iha ihb =>
    dsimp [fold_5, eval_5]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_5] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
