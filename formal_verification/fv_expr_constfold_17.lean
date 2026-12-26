/-! # fv_expr_constfold_17
Verified arithmetic expression evaluator and constant-folding soundness #17.
-/
inductive Expr_17 where
  | lit : Nat → Expr_17
  | add : Expr_17 → Expr_17 → Expr_17
  | mul : Expr_17 → Expr_17 → Expr_17

def eval_17 : Expr_17 → Nat
  | .lit n => n
  | .add a b => eval_17 a + eval_17 b
  | .mul a b => eval_17 a * eval_17 b

def fold_17 : Expr_17 → Expr_17
  | .lit n => .lit n
  | .add a b =>
    match fold_17 a, fold_17 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_17 a, fold_17 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_17_sound (e : Expr_17) : eval_17 (fold_17 e) = eval_17 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_17, eval_17]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_17]
  | mul a b iha ihb =>
    dsimp [fold_17, eval_17]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_17] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
