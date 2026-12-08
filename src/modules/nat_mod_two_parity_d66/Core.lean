namespace ParityMod.Core
structure ParityPlan where
  residue : Nat
  quotient : Nat
def parityClass (n : Nat) : Nat := n % 2
theorem parity_two_cases (n : Nat) : n % 2 = 0 ∨ n % 2 = 1 := by
  have h := Nat.mod_lt n (by decide : 0 < 2)
  omega
theorem twice_even (n : Nat) : (2 * n) % 2 = 0 := by
  rw [Nat.mul_mod_right]
theorem twice_succ_odd (n : Nat) : (2 * n + 1) % 2 = 1 := by
  rw [Nat.add_mod, Nat.mul_mod_right]
end ParityMod.Core
