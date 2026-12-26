/-! # pl_identity_law
Identity tautology `P → P` and its biconditional forms.
-/
theorem id_imp (P : Prop) : P → P := fun h => h
theorem id_iff (P : Prop) : P ↔ P := ⟨fun h => h, fun h => h⟩
theorem true_imp_id (P : Prop) : (True → P) ↔ P := ⟨fun h => h trivial, fun h _ => h⟩
theorem imp_true (P : Prop) : (P → True) ↔ True := ⟨fun _ => trivial, fun _ _ => trivial⟩
