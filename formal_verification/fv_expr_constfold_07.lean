/-! # fv_expr_constfold_07
Verified arithmetic expression evaluator and constant-folding soundness #7.
-/
inductive Expr_7 where
  | lit : Nat → Expr_7
  | add : Expr_7 → Expr_7 → Expr_7
  | mul : Expr_7 → Expr_7 → Expr_7

def eval_7 : Expr_7 → Nat
  | .lit n => n
  | .add a b => eval_7 a + eval_7 b
  | .mul a b => eval_7 a * eval_7 b

def fold_7 : Expr_7 → Expr_7
  | .lit n => .lit n
  | .add a b =>
    match fold_7 a, fold_7 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_7 a, fold_7 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_7_sound (e : Expr_7) : eval_7 (fold_7 e) = eval_7 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_7, eval_7]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_7]
  | mul a b iha ihb =>
    dsimp [fold_7, eval_7]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_7] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
