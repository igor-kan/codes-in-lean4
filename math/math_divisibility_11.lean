/-! # math_divisibility_11
Divisibility, modular arithmetic, and GCD properties for modulus 13.
-/
theorem dvd_mul_step_11 (n : Nat) : 13 ∣ 13 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_11 (a b : Nat) : (13 * a + b) % 13 = b % 13 :=
  Nat.mul_add_mod 13 a b

theorem gcd_self_11 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_11 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_11 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_11 (n : Nat) : (13 * n) % 13 = 0 := by
  simp [Nat.mul_mod_right]
