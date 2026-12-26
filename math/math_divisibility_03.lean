/-! # math_divisibility_03
Divisibility, modular arithmetic, and GCD properties for modulus 5.
-/
theorem dvd_mul_step_3 (n : Nat) : 5 ∣ 5 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_3 (a b : Nat) : (5 * a + b) % 5 = b % 5 :=
  Nat.mul_add_mod 5 a b

theorem gcd_self_3 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_3 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_3 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_3 (n : Nat) : (5 * n) % 5 = 0 := by
  simp [Nat.mul_mod_right]
