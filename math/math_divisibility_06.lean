/-! # math_divisibility_06
Divisibility, modular arithmetic, and GCD properties for modulus 8.
-/
theorem dvd_mul_step_6 (n : Nat) : 8 ∣ 8 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_6 (a b : Nat) : (8 * a + b) % 8 = b % 8 :=
  Nat.mul_add_mod 8 a b

theorem gcd_self_6 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_6 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_6 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_6 (n : Nat) : (8 * n) % 8 = 0 := by
  simp [Nat.mul_mod_right]
