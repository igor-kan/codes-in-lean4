namespace FactMonoD70.Core
structure FactPlan where
  arg : Nat
  value : Nat
def fact : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n
theorem fact_succ (n : Nat) : fact (n + 1) = (n + 1) * fact n := rfl
theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih =>
      show 0 < (n + 1) * fact n
      exact Nat.mul_pos (Nat.succ_pos n) ih
theorem fact_ge_one (n : Nat) : 1 <= fact n := Nat.succ_le_of_lt (fact_pos n)
theorem fact_mono (n : Nat) : fact n <= fact (n + 1) := by
  show fact n <= (n + 1) * fact n
  calc fact n = 1 * fact n := (Nat.one_mul (fact n)).symm
    _ <= (n + 1) * fact n := Nat.mul_le_mul_right (fact n) (by omega)
end FactMonoD70.Core
