/-! # fv_expr_constfold_24
Verified arithmetic expression evaluator and constant-folding soundness #24.
-/
inductive Expr_24 where
  | lit : Nat → Expr_24
  | add : Expr_24 → Expr_24 → Expr_24
  | mul : Expr_24 → Expr_24 → Expr_24

def eval_24 : Expr_24 → Nat
  | .lit n => n
  | .add a b => eval_24 a + eval_24 b
  | .mul a b => eval_24 a * eval_24 b

def fold_24 : Expr_24 → Expr_24
  | .lit n => .lit n
  | .add a b =>
    match fold_24 a, fold_24 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_24 a, fold_24 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_24_sound (e : Expr_24) : eval_24 (fold_24 e) = eval_24 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_24, eval_24]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_24]
  | mul a b iha ihb =>
    dsimp [fold_24, eval_24]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_24] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
