/-! # pl_absorption_laws
Propositional absorption identities.
-/
theorem absorb_and_or (P Q : Prop) : (P ∧ (P ∨ Q)) ↔ P :=
  ⟨fun h => h.1, fun hp => ⟨hp, Or.inl hp⟩⟩
theorem absorb_or_and (P Q : Prop) : (P ∨ (P ∧ Q)) ↔ P :=
  ⟨fun h => h.elim id (fun hpq => hpq.1), fun hp => Or.inl hp⟩
theorem absorb_and_or_r (P Q : Prop) : ((Q ∨ P) ∧ P) ↔ P :=
  ⟨fun h => h.2, fun hp => ⟨Or.inr hp, hp⟩⟩
theorem absorb_or_and_r (P Q : Prop) : ((Q ∧ P) ∨ P) ↔ P :=
  ⟨fun h => h.elim (fun hqp => hqp.2) id, fun hp => Or.inr hp⟩
