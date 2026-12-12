namespace FactMonoD70.PropTests
def fact : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n
theorem succ_law (n : Nat) : fact (n + 1) = (n + 1) * fact n := rfl
theorem positivity_law (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih =>
      show 0 < (n + 1) * fact n
      exact Nat.mul_pos (Nat.succ_pos n) ih
theorem monotone_law (n : Nat) : fact n <= fact (n + 1) := by
  show fact n <= (n + 1) * fact n
  calc fact n = 1 * fact n := (Nat.one_mul (fact n)).symm
    _ <= (n + 1) * fact n := Nat.mul_le_mul_right (fact n) (by omega)
end FactMonoD70.PropTests
