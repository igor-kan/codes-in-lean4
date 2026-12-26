/-! # pl_currying_laws
Currying, uncurrying, and argument permutation.
-/
theorem curry_iff (P Q R : Prop) : ((P ∧ Q) → R) ↔ (P → Q → R) :=
  ⟨fun f p q => f ⟨p, q⟩, fun f ⟨p, q⟩ => f p q⟩
theorem swap_args (P Q R : Prop) : (P → Q → R) ↔ (Q → P → R) :=
  ⟨fun f q p => f p q, fun f p q => f q p⟩
theorem s_combinator (P Q R : Prop) : (P → Q → R) → (P → Q) → P → R :=
  fun f g p => f p (g p)
theorem k_combinator (P Q : Prop) : P → Q → P := fun p _ => p
