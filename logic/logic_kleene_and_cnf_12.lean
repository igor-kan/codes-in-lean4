/-! # logic_kleene_and_cnf_12
Boolean clause evaluation and Kleene 3-valued logic module #12.
-/
inductive Tri12 where | F | U | T deriving DecidableEq, Repr
def triNot12 : Tri12 → Tri12
  | .F => .T | .U => .U | .T => .F
def triAnd12 : Tri12 → Tri12 → Tri12
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr12 : Tri12 → Tri12 → Tri12
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot12_inv (x : Tri12) : triNot12 (triNot12 x) = x := by cases x <;> rfl
theorem tri_dm_and_12 (x y : Tri12) : triNot12 (triAnd12 x y) = triOr12 (triNot12 x) (triNot12 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_12 (x y : Tri12) : triNot12 (triOr12 x y) = triAnd12 (triNot12 x) (triNot12 y) := by
  cases x <;> cases y <;> rfl
