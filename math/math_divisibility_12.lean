/-! # math_divisibility_12
Divisibility, modular arithmetic, and GCD properties for modulus 14.
-/
theorem dvd_mul_step_12 (n : Nat) : 14 ∣ 14 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_12 (a b : Nat) : (14 * a + b) % 14 = b % 14 :=
  Nat.mul_add_mod 14 a b

theorem gcd_self_12 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_12 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_12 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_12 (n : Nat) : (14 * n) % 14 = 0 := by
  simp [Nat.mul_mod_right]
