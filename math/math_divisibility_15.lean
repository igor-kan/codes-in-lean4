/-! # math_divisibility_15
Divisibility, modular arithmetic, and GCD properties for modulus 17.
-/
theorem dvd_mul_step_15 (n : Nat) : 17 ∣ 17 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_15 (a b : Nat) : (17 * a + b) % 17 = b % 17 :=
  Nat.mul_add_mod 17 a b

theorem gcd_self_15 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_15 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_15 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_15 (n : Nat) : (17 * n) % 17 = 0 := by
  simp [Nat.mul_mod_right]
