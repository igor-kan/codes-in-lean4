/-! # pl_construct_dilemma
Constructive and destructive dilemma rules.
-/
theorem constructive_dilemma (P Q R S : Prop)
    (hpq : P → Q) (hrs : R → S) (hpr : P ∨ R) : Q ∨ S :=
  hpr.elim (fun p => Or.inl (hpq p)) (fun r => Or.inr (hrs r))
theorem destructive_dilemma (P Q R S : Prop)
    (hpq : P → Q) (hrs : R → S) (hnqs : ¬Q ∨ ¬S) : ¬P ∨ ¬R :=
  hnqs.elim (fun nq => Or.inl (fun p => nq (hpq p))) (fun ns => Or.inr (fun r => ns (hrs r)))
