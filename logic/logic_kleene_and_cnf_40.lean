/-! # logic_kleene_and_cnf_40
Boolean clause evaluation and Kleene 3-valued logic module #40.
-/
inductive Tri40 where | F | U | T deriving DecidableEq, Repr
def triNot40 : Tri40 → Tri40
  | .F => .T | .U => .U | .T => .F
def triAnd40 : Tri40 → Tri40 → Tri40
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr40 : Tri40 → Tri40 → Tri40
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot40_inv (x : Tri40) : triNot40 (triNot40 x) = x := by cases x <;> rfl
theorem tri_dm_and_40 (x y : Tri40) : triNot40 (triAnd40 x y) = triOr40 (triNot40 x) (triNot40 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_40 (x y : Tri40) : triNot40 (triOr40 x y) = triAnd40 (triNot40 x) (triNot40 y) := by
  cases x <;> cases y <;> rfl
