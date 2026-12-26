/-! # logic_kleene_and_cnf_28
Boolean clause evaluation and Kleene 3-valued logic module #28.
-/
inductive Tri28 where | F | U | T deriving DecidableEq, Repr
def triNot28 : Tri28 → Tri28
  | .F => .T | .U => .U | .T => .F
def triAnd28 : Tri28 → Tri28 → Tri28
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr28 : Tri28 → Tri28 → Tri28
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot28_inv (x : Tri28) : triNot28 (triNot28 x) = x := by cases x <;> rfl
theorem tri_dm_and_28 (x y : Tri28) : triNot28 (triAnd28 x y) = triOr28 (triNot28 x) (triNot28 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_28 (x y : Tri28) : triNot28 (triOr28 x y) = triAnd28 (triNot28 x) (triNot28 y) := by
  cases x <;> cases y <;> rfl
