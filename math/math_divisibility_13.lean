/-! # math_divisibility_13
Divisibility, modular arithmetic, and GCD properties for modulus 15.
-/
theorem dvd_mul_step_13 (n : Nat) : 15 ∣ 15 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_13 (a b : Nat) : (15 * a + b) % 15 = b % 15 :=
  Nat.mul_add_mod 15 a b

theorem gcd_self_13 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_13 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_13 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_13 (n : Nat) : (15 * n) % 15 = 0 := by
  simp [Nat.mul_mod_right]
