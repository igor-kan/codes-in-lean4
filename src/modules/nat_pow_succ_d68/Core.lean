namespace PowSuccD68.Core
structure PowPlan where
  base : Nat
  exponent : Nat
theorem pow_succ_law (a n : Nat) : a ^ (n + 1) = a ^ n * a := Nat.pow_succ a n
theorem pow_one_law (a : Nat) : a ^ 1 = a := Nat.pow_one a
theorem pow_zero_law (a : Nat) : a ^ 0 = 1 := rfl
end PowSuccD68.Core
