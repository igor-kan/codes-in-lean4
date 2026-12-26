/-! # logic_kleene_and_cnf_08
Boolean clause evaluation and Kleene 3-valued logic module #8.
-/
inductive Tri8 where | F | U | T deriving DecidableEq, Repr
def triNot8 : Tri8 → Tri8
  | .F => .T | .U => .U | .T => .F
def triAnd8 : Tri8 → Tri8 → Tri8
  | .F, _ => .F | _, .F => .F | .T, x => x | x, .T => x | .U, .U => .U
def triOr8 : Tri8 → Tri8 → Tri8
  | .T, _ => .T | _, .T => .T | .F, x => x | x, .F => x | .U, .U => .U
theorem triNot8_inv (x : Tri8) : triNot8 (triNot8 x) = x := by cases x <;> rfl
theorem tri_dm_and_8 (x y : Tri8) : triNot8 (triAnd8 x y) = triOr8 (triNot8 x) (triNot8 y) := by
  cases x <;> cases y <;> rfl
theorem tri_dm_or_8 (x y : Tri8) : triNot8 (triOr8 x y) = triAnd8 (triNot8 x) (triNot8 y) := by
  cases x <;> cases y <;> rfl
