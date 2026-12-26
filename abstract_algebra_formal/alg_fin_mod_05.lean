/-! # alg_fin_mod_05
Additive and multiplicative modular arithmetic laws on `Fin 5`.
-/
/-- Addition modulo `5` is commutative. -/
theorem fin5_add_comm (a b : Fin 5) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 5`. -/
theorem fin5_add_zero (a : Fin 5) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 5`. -/
theorem fin5_mul_comm (a b : Fin 5) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 5`. -/
theorem fin5_mul_one (a : Fin 5) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `5`. -/
theorem fin5_add_neg (a : Fin 5) : (a.val + (5 - a.val)) % 5 = 0 := by
  omega
