namespace SqSumD71.Core
structure SqPlan where
  n : Nat
  total : Nat
def sqSum : Nat -> Nat
  | 0 => 0
  | n + 1 => sqSum n + (n + 1) * (n + 1)
theorem sqSum_succ (n : Nat) :
    sqSum (n + 1) = sqSum n + (n + 1) * (n + 1) := rfl
theorem sqSum_nonneg (n : Nat) : 0 <= sqSum n := Nat.zero_le (sqSum n)
theorem sqSum_mono (n : Nat) : sqSum n <= sqSum (n + 1) := by
  rw [sqSum_succ]
  exact Nat.le_add_right (sqSum n) ((n + 1) * (n + 1))
end SqSumD71.Core
