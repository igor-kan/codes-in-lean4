/-! # logic_kleene_and_cnf_24
Boolean clause evaluation and Kleene 3-valued logic module #24.
-/
inductive Tri24 where | F | U | T deriving DecidableEq, Repr
def triNot24 : Tri24 → Tri24
  | .F => .T | .U => .U | .T => .F
def triAnd24 : Tri24 → Tri24 → Tri24
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr24 : Tri24 → Tri24 → Tri24
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot24_inv (x : Tri24) : triNot24 (triNot24 x) = x := by cases x <;> rfl
theorem tri_dm_and_24 (x y : Tri24) : triNot24 (triAnd24 x y) = triOr24 (triNot24 x) (triNot24 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_24 (x y : Tri24) : triNot24 (triOr24 x y) = triAnd24 (triNot24 x) (triNot24 y) := by
  cases x <;> cases y <;> rfl
