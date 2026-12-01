namespace FactPos.Core
structure FactPlan where
  order : Nat
  value : Nat
def myFact : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * myFact n
theorem fact_pos (n : Nat) : 0 < myFact n := by
  induction n with
  | zero => decide
  | succ k ih =>
      show 0 < (k + 1) * myFact k
      exact Nat.mul_pos (Nat.succ_pos k) ih
theorem fact_succ (n : Nat) : myFact (n + 1) = (n + 1) * myFact n := rfl
theorem fact_ge_one (n : Nat) : 1 <= myFact n := fact_pos n
end FactPos.Core
