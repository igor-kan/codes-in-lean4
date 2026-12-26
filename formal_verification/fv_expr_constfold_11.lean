/-! # fv_expr_constfold_11
Verified arithmetic expression evaluator and constant-folding soundness #11.
-/
inductive Expr_11 where
  | lit : Nat → Expr_11
  | add : Expr_11 → Expr_11 → Expr_11
  | mul : Expr_11 → Expr_11 → Expr_11

def eval_11 : Expr_11 → Nat
  | .lit n => n
  | .add a b => eval_11 a + eval_11 b
  | .mul a b => eval_11 a * eval_11 b

def fold_11 : Expr_11 → Expr_11
  | .lit n => .lit n
  | .add a b =>
    match fold_11 a, fold_11 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_11 a, fold_11 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_11_sound (e : Expr_11) : eval_11 (fold_11 e) = eval_11 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_11, eval_11]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_11]
  | mul a b iha ihb =>
    dsimp [fold_11, eval_11]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_11] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
