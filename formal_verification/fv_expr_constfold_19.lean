/-! # fv_expr_constfold_19
Verified arithmetic expression evaluator and constant-folding soundness #19.
-/
inductive Expr_19 where
  | lit : Nat → Expr_19
  | add : Expr_19 → Expr_19 → Expr_19
  | mul : Expr_19 → Expr_19 → Expr_19

def eval_19 : Expr_19 → Nat
  | .lit n => n
  | .add a b => eval_19 a + eval_19 b
  | .mul a b => eval_19 a * eval_19 b

def fold_19 : Expr_19 → Expr_19
  | .lit n => .lit n
  | .add a b =>
    match fold_19 a, fold_19 b with
    | .lit 0, y => y
    | x, .lit 0 => x
    | .lit m, .lit n => .lit (m + n)
    | x, y => .add x y
  | .mul a b =>
    match fold_19 a, fold_19 b with
    | .lit 0, _ => .lit 0
    | _, .lit 0 => .lit 0
    | .lit 1, y => y
    | x, .lit 1 => x
    | .lit m, .lit n => .lit (m * n)
    | x, y => .mul x y

theorem fold_19_sound (e : Expr_19) : eval_19 (fold_19 e) = eval_19 e := by
  induction e with
  | lit n => rfl
  | add a b iha ihb =>
    dsimp [fold_19, eval_19]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_19]
  | mul a b iha ihb =>
    dsimp [fold_19, eval_19]
    rw [← iha, ← ihb]
    split <;> simp_all [eval_19] <;> (first | (rw [← iha]; simp) | (rw [← ihb]; simp))
