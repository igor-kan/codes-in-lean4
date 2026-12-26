/-! # fv_expr_constfold_02
Verified arithmetic expression evaluator and constant-folding soundness #2.
-/
inductive Expr_2 where
  | lit : Nat → Expr_2
  | add : Expr_2 → Expr_2 → Expr_2
  | mul : Expr_2 → Expr_2 → Expr_2

def eval_2 : Expr_2 → Nat
  | .lit n => n
  | .add a b => eval_2 a + eval_2 b
  | .mul a b => eval_2 a * eval_2 b

def fold_2 : Expr_2 → Expr_2
  | .lit n => .lit n
  | .add a b =>
    match fold_2 a, fold_2 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_2 a, fold_2 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_2_sound (e : Expr_2) : eval_2 (fold_2 e) = eval_2 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_2, eval_2]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_2]
  | mul a b iha ihb =>
    dsimp [fold_2, eval_2]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_2] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
