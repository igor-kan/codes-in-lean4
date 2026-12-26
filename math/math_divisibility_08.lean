/-! # math_divisibility_08
Divisibility, modular arithmetic, and GCD properties for modulus 10.
-/
theorem dvd_mul_step_8 (n : Nat) : 10 ∣ 10 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_8 (a b : Nat) : (10 * a + b) % 10 = b % 10 :=
  Nat.mul_add_mod 10 a b

theorem gcd_self_8 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_8 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_8 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_8 (n : Nat) : (10 * n) % 10 = 0 := by
  simp [Nat.mul_mod_right]
