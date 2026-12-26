/-! # math_divisibility_02
Divisibility, modular arithmetic, and GCD properties for modulus 4.
-/
theorem dvd_mul_step_2 (n : Nat) : 4 ∣ 4 * n := ⟨n, rfl⟩

theorem mod_mul_cancel_2 (a b : Nat) : (4 * a + b) % 4 = b % 4 :=
  Nat.mul_add_mod 4 a b

theorem gcd_self_2 (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n

theorem gcd_zero_right_2 (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n

theorem gcd_zero_left_2 (n : Nat) : Nat.gcd 0 n = n := Nat.gcd_zero_left n

theorem mul_mod_zero_2 (n : Nat) : (4 * n) % 4 = 0 := by
  simp [Nat.mul_mod_right]
