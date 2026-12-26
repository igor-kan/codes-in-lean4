/-! # logic_kleene_and_cnf_16
Boolean clause evaluation and Kleene 3-valued logic module #16.
-/
inductive Tri16 where | F | U | T deriving DecidableEq, Repr
def triNot16 : Tri16 → Tri16
  | .F => .T | .U => .U | .T => .F
def triAnd16 : Tri16 → Tri16 → Tri16
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr16 : Tri16 → Tri16 → Tri16
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot16_inv (x : Tri16) : triNot16 (triNot16 x) = x := by cases x <;> rfl
theorem tri_dm_and_16 (x y : Tri16) : triNot16 (triAnd16 x y) = triOr16 (triNot16 x) (triNot16 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_16 (x y : Tri16) : triNot16 (triOr16 x y) = triAnd16 (triNot16 x) (triNot16 y) := by
  cases x <;> cases y <;> rfl
