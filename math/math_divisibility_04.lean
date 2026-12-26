/-! # math_divisibility_04
Divisibility, modular arithmetic, and GCD properties for modulus 6.
-/
theorem dvd_mul_step_4 (n : Nat) : 6 ∣ 6 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_4 (a b : Nat) : (6 * a + b) % 6 = b % 6 :=
  Nat.mul_add_mod 6 a b

theorem gcd_self_4 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_4 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_4 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_4 (n : Nat) : (6 * n) % 6 = 0 := by
  simp [Nat.mul_mod_right]
