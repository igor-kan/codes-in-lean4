/-! # pl_demorgan_intuitionistic
Intuitionistic De Morgan equivalences and one-way laws.
-/
theorem not_or_iff_and_not (P Q : Prop) : ¬(P ∨ Q) ↔ (¬P ∧ ¬Q) :=
  ⟨fun h => ⟨fun p => h (Or.inl p), fun q => h (Or.inr q)⟩,
   fun ⟨np, nq⟩ h => h.elim np nq⟩
theorem or_not_imp_not_and (P Q : Prop) : (¬P ∨ ¬Q) → ¬(P ∧ Q) :=
  fun h ⟨p, q⟩ => h.elim (fun np => np p) (fun nq => nq q)
theorem imp_not_and_iff (P Q : Prop) : (P → ¬Q) ↔ ¬(P ∧ Q) :=
  ⟨fun f ⟨p, q⟩ => f p q, fun h p q => h ⟨p, q⟩⟩
