namespace PowTwoGrow.PropTests
structure PowPlan where
  exponent : Nat
  value : Nat
theorem positivity (n : Nat) : 0 < 2 ^ n := Nat.pow_pos (by decide : 0 < 2)
theorem successor_law (n : Nat) : 2 ^ (n + 1) = 2 * 2 ^ n := by
  rw [Nat.pow_succ']
theorem at_least_one (n : Nat) : 1 <= 2 ^ n := positivity n
end PowTwoGrow.PropTests
