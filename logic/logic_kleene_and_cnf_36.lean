/-! # logic_kleene_and_cnf_36
Boolean clause evaluation and Kleene 3-valued logic module #36.
-/
inductive Tri36 where | F | U | T deriving DecidableEq, Repr
def triNot36 : Tri36 → Tri36
  | .F => .T | .U => .U | .T => .F
def triAnd36 : Tri36 → Tri36 → Tri36
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr36 : Tri36 → Tri36 → Tri36
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot36_inv (x : Tri36) : triNot36 (triNot36 x) = x := by cases x <;> rfl
theorem tri_dm_and_36 (x y : Tri36) : triNot36 (triAnd36 x y) = triOr36 (triNot36 x) (triNot36 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_36 (x y : Tri36) : triNot36 (triOr36 x y) = triAnd36 (triNot36 x) (triNot36 y) := by
  cases x <;> cases y <;> rfl
