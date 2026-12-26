/-! # pl_non_contradiction
Law of non-contradiction and ex falso quodlibet.
-/
theorem non_contradiction (P : Prop) : ¬(P ∧ ¬P) := fun ⟨p, np⟩ => np p
theorem ex_falso (P : Prop) : False → P := False.elim
theorem imp_false_iff_not (P : Prop) : (P → False) ↔ ¬P := Iff.rfl
theorem absurd_symm (P : Prop) : ¬(¬P ∧ P) := fun ⟨np, p⟩ => np p
