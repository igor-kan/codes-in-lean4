namespace HalfDoubleD69.PropTests
theorem reconstruct_law (n : Nat) : 2 * (n / 2) + n % 2 = n := Nat.div_add_mod n 2
theorem remainder_bound (n : Nat) : n % 2 <= 1 := by
  have h := Nat.mod_lt n (by decide : 0 < 2)
  omega
theorem even_or_odd (n : Nat) : n % 2 = 0 ∨ n % 2 = 1 := by
  have h := Nat.mod_lt n (by decide : 0 < 2)
  omega
end HalfDoubleD69.PropTests
