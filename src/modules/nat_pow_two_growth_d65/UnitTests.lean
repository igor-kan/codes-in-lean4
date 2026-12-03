namespace PowTwoGrow.UnitTests
structure PowPlan where
  exponent : Nat
  value : Nat
theorem pow_zero : 2 ^ 0 = 1 := rfl
theorem pow_three : 2 ^ 3 = 8 := rfl
theorem pow_ten : 2 ^ 10 = 1024 := rfl
end PowTwoGrow.UnitTests
