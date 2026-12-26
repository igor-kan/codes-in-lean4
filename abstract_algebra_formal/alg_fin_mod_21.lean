/-! # alg_fin_mod_21
Additive and multiplicative modular arithmetic laws on `Fin 21`.
-/
/-- Addition modulo `21` is commutative. -/
theorem fin21_add_comm (a b : Fin 21) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 21`. -/
theorem fin21_add_zero (a : Fin 21) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 21`. -/
theorem fin21_mul_comm (a b : Fin 21) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 21`. -/
theorem fin21_mul_one (a : Fin 21) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `21`. -/
theorem fin21_add_neg (a : Fin 21) : (a.val + (21 - a.val)) % 21 = 0 := by
  omega
