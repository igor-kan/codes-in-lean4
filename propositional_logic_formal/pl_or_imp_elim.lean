/-! # pl_or_imp_elim
Case elimination equivalence `(P ∨ Q) → R ↔ (P → R) ∧ (Q → R)`.
-/
theorem or_imp_iff (P Q R : Prop) : ((P ∨ Q) → R) ↔ ((P → R) ∧ (Q → R)) :=
  ⟨fun f => ⟨fun p => f (Or.inl p), fun q => f (Or.inr q)⟩,
   fun ⟨fp, fq⟩ h => h.elim fp fq⟩
theorem imp_and_iff (P Q R : Prop) : (P → (Q ∧ R)) ↔ ((P → Q) ∧ (P → R)) :=
  ⟨fun f => ⟨fun p => (f p).1, fun p => (f p).2⟩,
   fun ⟨fq, fr⟩ p => ⟨fq p, fr p⟩⟩
