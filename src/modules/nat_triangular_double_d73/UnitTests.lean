namespace TriSumD73.UnitTests
def rangeSum : Nat -> Nat
  | 0 => 0
  | n + 1 => rangeSum n + (n + 1)
theorem ground_four : rangeSum 4 = 10 := rfl
theorem ground_zero : rangeSum 0 = 0 := rfl
theorem ground_five : rangeSum 5 = 15 := rfl
end TriSumD73.UnitTests
