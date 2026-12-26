/-! # alg_fin_mod_08
Additive and multiplicative modular arithmetic laws on `Fin 8`.
-/
/-- Addition modulo `8` is commutative. -/
theorem fin8_add_comm (a b : Fin 8) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 8`. -/
theorem fin8_add_zero (a : Fin 8) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 8`. -/
theorem fin8_mul_comm (a b : Fin 8) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 8`. -/
theorem fin8_mul_one (a : Fin 8) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `8`. -/
theorem fin8_add_neg (a : Fin 8) : (a.val + (8 - a.val)) % 8 = 0 := by
  omega
