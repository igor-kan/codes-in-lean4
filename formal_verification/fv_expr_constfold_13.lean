/-! # fv_expr_constfold_13
Verified arithmetic expression evaluator and constant-folding soundness #13.
-/
inductive Expr_13 where
  | lit : Nat → Expr_13
  | add : Expr_13 → Expr_13 → Expr_13
  | mul : Expr_13 → Expr_13 → Expr_13

def eval_13 : Expr_13 → Nat
  | .lit n => n
  | .add a b => eval_13 a + eval_13 b
  | .mul a b => eval_13 a * eval_13 b

def fold_13 : Expr_13 → Expr_13
  | .lit n => .lit n
  | .add a b =>
    match fold_13 a, fold_13 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_13 a, fold_13 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_13_sound (e : Expr_13) : eval_13 (fold_13 e) = eval_13 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_13, eval_13]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_13]
  | mul a b iha ihb =>
    dsimp [fold_13, eval_13]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_13] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
