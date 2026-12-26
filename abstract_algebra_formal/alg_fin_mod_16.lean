/-! # alg_fin_mod_16
Additive and multiplicative modular arithmetic laws on `Fin 16`.
-/
/-- Addition modulo `16` is commutative. -/
theorem fin16_add_comm (a b : Fin 16) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 16`. -/
theorem fin16_add_zero (a : Fin 16) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 16`. -/
theorem fin16_mul_comm (a b : Fin 16) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 16`. -/
theorem fin16_mul_one (a : Fin 16) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `16`. -/
theorem fin16_add_neg (a : Fin 16) : (a.val + (16 - a.val)) % 16 = 0 := by
  omega
