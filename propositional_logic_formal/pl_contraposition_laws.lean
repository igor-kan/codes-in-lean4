/-! # pl_contraposition_laws
Intuitionistic contraposition and modus tollens.
-/
theorem contraposition (P Q : Prop) : (P → Q) → (¬Q → ¬P) := fun h hnq hp => hnq (h hp)
theorem modus_tollens (P Q : Prop) (h : P → Q) (hnq : ¬Q) : ¬P := fun hp => hnq (h hp)
theorem modus_ponens (P Q : Prop) (hp : P) (h : P → Q) : Q := h hp
theorem syllogism (P Q R : Prop) (h1 : P → Q) (h2 : Q → R) : P → R := fun hp => h2 (h1 hp)
