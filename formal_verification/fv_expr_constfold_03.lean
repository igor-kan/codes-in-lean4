/-! # fv_expr_constfold_03
Verified arithmetic expression evaluator and constant-folding soundness #3.
-/
inductive Expr_3 where
  | lit : Nat → Expr_3
  | add : Expr_3 → Expr_3 → Expr_3
  | mul : Expr_3 → Expr_3 → Expr_3

def eval_3 : Expr_3 → Nat
  | .lit n => n
  | .add a b => eval_3 a + eval_3 b
  | .mul a b => eval_3 a * eval_3 b

def fold_3 : Expr_3 → Expr_3
  | .lit n => .lit n
  | .add a b =>
    match fold_3 a, fold_3 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_3 a, fold_3 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_3_sound (e : Expr_3) : eval_3 (fold_3 e) = eval_3 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_3, eval_3]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_3]
  | mul a b iha ihb =>
    dsimp [fold_3, eval_3]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_3] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
