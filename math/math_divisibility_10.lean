/-! # math_divisibility_10
Divisibility, modular arithmetic, and GCD properties for modulus 12.
-/
theorem dvd_mul_step_10 (n : Nat) : 12 ∣ 12 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_10 (a b : Nat) : (12 * a + b) % 12 = b % 12 :=
  Nat.mul_add_mod 12 a b

theorem gcd_self_10 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_10 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_10 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_10 (n : Nat) : (12 * n) % 12 = 0 := by
  simp [Nat.mul_mod_right]
