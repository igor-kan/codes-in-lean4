/-! # logic_kleene_and_cnf_20
Boolean clause evaluation and Kleene 3-valued logic module #20.
-/
inductive Tri20 where | F | U | T deriving DecidableEq, Repr
def triNot20 : Tri20 → Tri20
  | .F => .T | .U => .U | .T => .F
def triAnd20 : Tri20 → Tri20 → Tri20
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr20 : Tri20 → Tri20 → Tri20
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot20_inv (x : Tri20) : triNot20 (triNot20 x) = x := by cases x <;> rfl
theorem tri_dm_and_20 (x y : Tri20) : triNot20 (triAnd20 x y) = triOr20 (triNot20 x) (triNot20 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_20 (x y : Tri20) : triNot20 (triOr20 x y) = triAnd20 (triNot20 x) (triNot20 y) := by
  cases x <;> cases y <;> rfl
