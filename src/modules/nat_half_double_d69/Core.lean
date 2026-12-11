namespace HalfDoubleD69.Core
structure HalfPlan where
  value : Nat
  parity : Nat
theorem double_div_two_add_mod (n : Nat) : 2 * (n / 2) + n % 2 = n :=
  Nat.div_add_mod n 2
theorem mod_two_lt (n : Nat) : n % 2 < 2 := Nat.mod_lt n (by decide)
theorem mod_two_le_one (n : Nat) : n % 2 <= 1 := by
  have h := mod_two_lt n
  omega
theorem even_or_odd (n : Nat) : n % 2 = 0 ∨ n % 2 = 1 := by
  have h := mod_two_lt n
  omega
end HalfDoubleD69.Core
