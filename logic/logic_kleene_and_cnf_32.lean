/-! # logic_kleene_and_cnf_32
Boolean clause evaluation and Kleene 3-valued logic module #32.
-/
inductive Tri32 where | F | U | T deriving DecidableEq, Repr
def triNot32 : Tri32 → Tri32
  | .F => .T | .U => .U | .T => .F
def triAnd32 : Tri32 → Tri32 → Tri32
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr32 : Tri32 → Tri32 → Tri32
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot32_inv (x : Tri32) : triNot32 (triNot32 x) = x := by cases x <;> rfl
theorem tri_dm_and_32 (x y : Tri32) : triNot32 (triAnd32 x y) = triOr32 (triNot32 x) (triNot32 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_32 (x y : Tri32) : triNot32 (triOr32 x y) = triAnd32 (triNot32 x) (triNot32 y) := by
  cases x <;> cases y <;> rfl
