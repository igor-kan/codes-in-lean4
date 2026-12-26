/-! # pl_distributivity_and_or
Distributivity of conjunction over disjunction.
-/
theorem and_or_distrib_left (P Q R : Prop) :
    (P ∧ (Q ∨ R)) ↔ ((P ∧ Q) ∨ (P ∧ R)) :=
  ⟨fun ⟨p, qr⟩ => qr.elim (fun q => Or.inl ⟨p, q⟩) (fun r => Or.inr ⟨p, r⟩),
   fun h => h.elim (fun ⟨p, q⟩ => ⟨p, Or.inl q⟩) (fun ⟨p, r⟩ => ⟨p, Or.inr r⟩)⟩
theorem and_or_distrib_right (P Q R : Prop) :
    ((P ∨ Q) ∧ R) ↔ ((P ∧ R) ∨ (Q ∧ R)) :=
  ⟨fun ⟨pq, r⟩ => pq.elim (fun p => Or.inl ⟨p, r⟩) (fun q => Or.inr ⟨q, r⟩),
   fun h => h.elim (fun ⟨p, r⟩ => ⟨Or.inl p, r⟩) (fun ⟨q, r⟩ => ⟨Or.inr q, r⟩)⟩
