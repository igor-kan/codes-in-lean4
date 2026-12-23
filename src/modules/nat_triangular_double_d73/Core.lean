namespace TriSumD73.Core
def rangeSum : Nat -> Nat
  | 0 => 0
  | n + 1 => rangeSum n + (n + 1)
theorem two_mul_rangeSum (n : Nat) :
    2 * rangeSum n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [rangeSum]
      calc
        2 * (rangeSum n + (n + 1)) = 2 * rangeSum n + 2 * (n + 1) := by rw [Nat.mul_add]
        _ = n * (n + 1) + 2 * (n + 1) := by rw [ih]
        _ = (n + 2) * (n + 1) := by rw [Nat.add_mul]
        _ = (n + 1) * (n + 2) := by rw [Nat.mul_comm]
end TriSumD73.Core
