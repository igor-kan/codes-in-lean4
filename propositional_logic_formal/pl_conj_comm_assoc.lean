/-! # pl_conj_comm_assoc
Commutativity, associativity, and idempotence of conjunction.
-/
theorem and_comm_law (P Q : Prop) : (P ∧ Q) ↔ (Q ∧ P) := ⟨fun ⟨a, b⟩ => ⟨b, a⟩, fun ⟨b, a⟩ => ⟨a, b⟩⟩
theorem and_assoc_law (P Q R : Prop) : ((P ∧ Q) ∧ R) ↔ (P ∧ (Q ∧ R)) :=
  ⟨fun ⟨⟨a, b⟩, c⟩ => ⟨a, ⟨b, c⟩⟩, fun ⟨a, ⟨b, c⟩⟩ => ⟨⟨a, b⟩, c⟩⟩
theorem and_idem_law (P : Prop) : (P ∧ P) ↔ P := ⟨fun h => h.1, fun h => ⟨h, h⟩⟩
theorem and_true_law (P : Prop) : (P ∧ True) ↔ P := ⟨fun h => h.1, fun h => ⟨h, trivial⟩⟩
