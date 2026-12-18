namespace SqSumD71.PropTests
def sqSum : Nat -> Nat
  | 0 => 0
  | n + 1 => sqSum n + (n + 1) * (n + 1)
theorem succ_law (n : Nat) :
    sqSum (n + 1) = sqSum n + (n + 1) * (n + 1) := rfl
theorem nonneg_law (n : Nat) : 0 <= sqSum n := Nat.zero_le (sqSum n)
theorem monotone_law (n : Nat) : sqSum n <= sqSum (n + 1) := by
  rw [succ_law]
  exact Nat.le_add_right (sqSum n) ((n + 1) * (n + 1))
end SqSumD71.PropTests
