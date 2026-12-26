/-! # math_divisibility_05
Divisibility, modular arithmetic, and GCD properties for modulus 7.
-/
theorem dvd_mul_step_5 (n : Nat) : 7 ∣ 7 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_5 (a b : Nat) : (7 * a + b) % 7 = b % 7 :=
  Nat.mul_add_mod 7 a b

theorem gcd_self_5 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_5 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_5 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_5 (n : Nat) : (7 * n) % 7 = 0 := by
  simp [Nat.mul_mod_right]
