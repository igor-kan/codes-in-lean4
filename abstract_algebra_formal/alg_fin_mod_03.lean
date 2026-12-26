/-! # alg_fin_mod_03
Additive and multiplicative modular arithmetic laws on `Fin 3`.
-/
/-- Addition modulo `3` is commutative. -/
theorem fin3_add_comm (a b : Fin 3) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 3`. -/
theorem fin3_add_zero (a : Fin 3) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 3`. -/
theorem fin3_mul_comm (a b : Fin 3) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 3`. -/
theorem fin3_mul_one (a : Fin 3) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `3`. -/
theorem fin3_add_neg (a : Fin 3) : (a.val + (3 - a.val)) % 3 = 0 := by
  omega
