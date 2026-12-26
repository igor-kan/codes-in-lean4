/-! # fv_expr_constfold_18
Verified arithmetic expression evaluator and constant-folding soundness #18.
-/
inductive Expr_18 where
  | lit : Nat → Expr_18
  | add : Expr_18 → Expr_18 → Expr_18
  | mul : Expr_18 → Expr_18 → Expr_18

def eval_18 : Expr_18 → Nat
  | .lit n => n
  | .add a b => eval_18 a + eval_18 b
  | .mul a b => eval_18 a * eval_18 b

def fold_18 : Expr_18 → Expr_18
  | .lit n => .lit n
  | .add a b =>
    match fold_18 a, fold_18 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_18 a, fold_18 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_18_sound (e : Expr_18) : eval_18 (fold_18 e) = eval_18 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_18, eval_18]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_18]
  | mul a b iha ihb =>
    dsimp [fold_18, eval_18]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_18] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
