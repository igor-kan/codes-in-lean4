/-! # fv_expr_constfold_04
Verified arithmetic expression evaluator and constant-folding soundness #4.
-/
inductive Expr_4 where
  | lit : Nat → Expr_4
  | add : Expr_4 → Expr_4 → Expr_4
  | mul : Expr_4 → Expr_4 → Expr_4

def eval_4 : Expr_4 → Nat
  | .lit n => n
  | .add a b => eval_4 a + eval_4 b
  | .mul a b => eval_4 a * eval_4 b

def fold_4 : Expr_4 → Expr_4
  | .lit n => .lit n
  | .add a b =>
    match fold_4 a, fold_4 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_4 a, fold_4 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_4_sound (e : Expr_4) : eval_4 (fold_4 e) = eval_4 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_4, eval_4]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_4]
  | mul a b iha ihb =>
    dsimp [fold_4, eval_4]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_4] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
