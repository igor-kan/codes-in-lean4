/-! # logic_kleene_and_cnf_04
Boolean clause evaluation and Kleene 3-valued logic module #4.
-/
inductive Tri4 where | F | U | T deriving DecidableEq, Repr
def triNot4 : Tri4 → Tri4
  | .F => .T | .U => .U | .T => .F
def triAnd4 : Tri4 → Tri4 → Tri4
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr4 : Tri4 → Tri4 → Tri4
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot4_inv (x : Tri4) : triNot4 (triNot4 x) = x := by cases x <;> rfl
theorem tri_dm_and_4 (x y : Tri4) : triNot4 (triAnd4 x y) = triOr4 (triNot4 x) (triNot4 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_4 (x y : Tri4) : triNot4 (triOr4 x y) = triAnd4 (triNot4 x) (triNot4 y) := by
  cases x <;> cases y <;> rfl
