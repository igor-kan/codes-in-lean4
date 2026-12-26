/-! # math_divisibility_09
Divisibility, modular arithmetic, and GCD properties for modulus 11.
-/
theorem dvd_mul_step_9 (n : Nat) : 11 ∣ 11 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_9 (a b : Nat) : (11 * a + b) % 11 = b % 11 :=
  Nat.mul_add_mod 11 a b

theorem gcd_self_9 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_9 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_9 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_9 (n : Nat) : (11 * n) % 11 = 0 := by
  simp [Nat.mul_mod_right]
