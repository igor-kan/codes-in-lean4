/-! # math_divisibility_01
Divisibility, modular arithmetic, and GCD properties for modulus 3.
-/
theorem dvd_mul_step_1 (n : Nat) : 3 ∣ 3 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_1 (a b : Nat) : (3 * a + b) % 3 = b % 3 :=
  Nat.mul_add_mod 3 a b

theorem gcd_self_1 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_1 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_1 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_1 (n : Nat) : (3 * n) % 3 = 0 := by
  simp [Nat.mul_mod_right]
