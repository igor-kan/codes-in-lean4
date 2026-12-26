/-! # fv_expr_constfold_25
Verified arithmetic expression evaluator and constant-folding soundness #25.
-/
inductive Expr_25 where
  | lit : Nat → Expr_25
  | add : Expr_25 → Expr_25 → Expr_25
  | mul : Expr_25 → Expr_25 → Expr_25

def eval_25 : Expr_25 → Nat
  | .lit n => n
  | .add a b => eval_25 a + eval_25 b
  | .mul a b => eval_25 a * eval_25 b

def fold_25 : Expr_25 → Expr_25
  | .lit n => .lit n
  | .add a b =>
    match fold_25 a, fold_25 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_25 a, fold_25 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_25_sound (e : Expr_25) : eval_25 (fold_25 e) = eval_25 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_25, eval_25]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_25]
  | mul a b iha ihb =>
    dsimp [fold_25, eval_25]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_25] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
