/-! # math_divisibility_07
Divisibility, modular arithmetic, and GCD properties for modulus 9.
-/
theorem dvd_mul_step_7 (n : Nat) : 9 ∣ 9 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_7 (a b : Nat) : (9 * a + b) % 9 = b % 9 :=
  Nat.mul_add_mod 9 a b

theorem gcd_self_7 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_7 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_7 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_7 (n : Nat) : (9 * n) % 9 = 0 := by
  simp [Nat.mul_mod_right]
