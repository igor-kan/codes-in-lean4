/-! # math_divisibility_14
Divisibility, modular arithmetic, and GCD properties for modulus 16.
-/
theorem dvd_mul_step_14 (n : Nat) : 16 ∣ 16 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_14 (a b : Nat) : (16 * a + b) % 16 = b % 16 :=
  Nat.mul_add_mod 16 a b

theorem gcd_self_14 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_14 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_14 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_14 (n : Nat) : (16 * n) % 16 = 0 := by
  simp [Nat.mul_mod_right]
