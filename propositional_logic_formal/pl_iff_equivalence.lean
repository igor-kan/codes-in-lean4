/-! # pl_iff_equivalence
Biconditional reflexivity, symmetry, transitivity, and congruence.
-/
theorem iff_refl_law (P : Prop) : P ↔ P := Iff.rfl
theorem iff_symm_law (P Q : Prop) : (P ↔ Q) → (Q ↔ P) := fun h => h.symm
theorem iff_trans_law (P Q R : Prop) : (P ↔ Q) → (Q ↔ R) → (P ↔ R) := fun h1 h2 => h1.trans h2
theorem iff_not_congr (P Q : Prop) (h : P ↔ Q) : ¬P ↔ ¬Q :=
  ⟨fun np q => np (h.mpr q), fun nq p => nq (h.mp p)⟩
