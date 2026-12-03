namespace PowTwoGrow.Core
structure PowPlan where
  exponent : Nat
  value : Nat
theorem pow2_pos (n : Nat) : 0 < 2 ^ n := Nat.pow_pos (by decide : 0 < 2)
theorem pow2_succ (n : Nat) : 2 ^ (n + 1) = 2 * 2 ^ n := by
  rw [Nat.pow_succ']
theorem pow2_ge_one (n : Nat) : 1 <= 2 ^ n := pow2_pos n
theorem pow2_ne_zero (n : Nat) : 2 ^ n ≠ 0 := by
  intro h
  have hp : 0 < 2 ^ n := pow2_pos n
  rw [h] at hp
  exact Nat.lt_irrefl 0 hp
end PowTwoGrow.Core
