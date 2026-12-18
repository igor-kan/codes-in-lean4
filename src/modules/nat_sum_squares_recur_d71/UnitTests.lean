namespace SqSumD71.UnitTests
def sqSum : Nat -> Nat
  | 0 => 0
  | n + 1 => sqSum n + (n + 1) * (n + 1)
theorem sq_zero : sqSum 0 = 0 := rfl
theorem sq_three : sqSum 3 = 14 := rfl
theorem sq_four : sqSum 4 = 30 := rfl
end SqSumD71.UnitTests
