/-! # pl_disjunctive_syllogism
Disjunctive syllogism and resolution rule.
-/
theorem disj_syll_left (P Q : Prop) (h : P ∨ Q) (np : ¬P) : Q :=
  h.elim (fun p => absurd p np) id
theorem disj_syll_right (P Q : Prop) (h : P ∨ Q) (nq : ¬Q) : P :=
  h.elim id (fun q => absurd q nq)
theorem resolution_rule (P Q R : Prop) (h1 : P ∨ Q) (h2 : ¬Q ∨ R) : P ∨ R :=
  h1.elim Or.inl (fun q => h2.elim (fun nq => absurd q nq) Or.inr)
