/-! # pl_distributivity_or_and
Distributivity of disjunction over conjunction.
-/
theorem or_and_distrib_left (P Q R : Prop) :
    (P ∨ (Q ∧ R)) ↔ ((P ∨ Q) ∧ (P ∨ R)) :=
  ⟨fun h => h.elim (fun p => ⟨Or.inl p, Or.inl p⟩) (fun ⟨q, r⟩ => ⟨Or.inr q, Or.inr r⟩),
   fun ⟨pq, pr⟩ => pq.elim Or.inl (fun q => pr.elim Or.inl (fun r => Or.inr ⟨q, r⟩))⟩
theorem or_and_distrib_right (P Q R : Prop) :
    ((P ∧ Q) ∨ R) ↔ ((P ∨ R) ∧ (Q ∨ R)) :=
  ⟨fun h => h.elim (fun ⟨p, q⟩ => ⟨Or.inl p, Or.inl q⟩) (fun r => ⟨Or.inr r, Or.inr r⟩),
   fun ⟨pr, qr⟩ => pr.elim (fun p => qr.elim (fun q => Or.inl ⟨p, q⟩) Or.inr) Or.inr⟩
