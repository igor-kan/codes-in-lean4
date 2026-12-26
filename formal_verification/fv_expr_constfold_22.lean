/-! # fv_expr_constfold_22
Verified arithmetic expression evaluator and constant-folding soundness #22.
-/
inductive Expr_22 where
  | lit : Nat → Expr_22
  | add : Expr_22 → Expr_22 → Expr_22
  | mul : Expr_22 → Expr_22 → Expr_22

def eval_22 : Expr_22 → Nat
  | .lit n => n
  | .add a b => eval_22 a + eval_22 b
  | .mul a b => eval_22 a * eval_22 b

def fold_22 : Expr_22 → Expr_22
  | .lit n => .lit n
  | .add a b =>
    match fold_22 a, fold_22 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_22 a, fold_22 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_22_sound (e : Expr_22) : eval_22 (fold_22 e) = eval_22 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_22, eval_22]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_22]
  | mul a b iha ihb =>
    dsimp [fold_22, eval_22]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_22] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
