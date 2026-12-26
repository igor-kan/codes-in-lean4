/-! # pl_double_neg_intro
Double negation introduction and triple negation collapse.
-/
theorem dni (P : Prop) : P → ¬¬P := fun h hn => hn h
theorem triple_neg_elim (P : Prop) : ¬¬¬P → ¬P := fun h hp => h (fun hn => hn hp)
theorem triple_neg_iff (P : Prop) : ¬¬¬P ↔ ¬P := ⟨triple_neg_elim P, dni (¬P)⟩
theorem neg_imp_neg_dn (P Q : Prop) : (P → Q) → (¬¬P → ¬¬Q) := fun f hn hnq => hn (fun hp => hnq (f hp))
