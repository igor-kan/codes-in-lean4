/-! # fv_expr_constfold_06
Verified arithmetic expression evaluator and constant-folding soundness #6.
-/
inductive Expr_6 where
  | lit : Nat → Expr_6
  | add : Expr_6 → Expr_6 → Expr_6
  | mul : Expr_6 → Expr_6 → Expr_6

def eval_6 : Expr_6 → Nat
  | .lit n => n
  | .add a b => eval_6 a + eval_6 b
  | .mul a b => eval_6 a * eval_6 b

def fold_6 : Expr_6 → Expr_6
  | .lit n => .lit n
  | .add a b =>
    match fold_6 a, fold_6 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_6 a, fold_6 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_6_sound (e : Expr_6) : eval_6 (fold_6 e) = eval_6 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_6, eval_6]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_6]
  | mul a b iha ihb =>
    dsimp [fold_6, eval_6]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_6] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
