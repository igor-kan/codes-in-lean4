/-! # pl_disj_comm_assoc
Commutativity, associativity, and idempotence of disjunction.
-/
theorem or_comm_law (P Q : Prop) : (P ∨ Q) ↔ (Q ∨ P) :=
  ⟨fun h => h.elim Or.inr Or.inl, fun h => h.elim Or.inr Or.inl⟩
theorem or_assoc_law (P Q R : Prop) : ((P ∨ Q) ∨ R) ↔ (P ∨ (Q ∨ R)) :=
  ⟨fun h => h.elim (fun h1 => h1.elim Or.inl (fun q => Or.inr (Or.inl q))) (fun r => Or.inr (Or.inr r)),
   fun h => h.elim (fun p => Or.inl (Or.inl p)) (fun h1 => h1.elim (fun q => Or.inl (Or.inr q)) Or.inr)⟩
theorem or_idem_law (P : Prop) : (P ∨ P) ↔ P := ⟨fun h => h.elim id id, Or.inl⟩
theorem or_false_law (P : Prop) : (P ∨ False) ↔ P := ⟨fun h => h.elim id False.elim, Or.inl⟩
