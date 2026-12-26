/-! # alg_fin_mod_11
Additive and multiplicative modular arithmetic laws on `Fin 11`.
-/
/-- Addition modulo `11` is commutative. -/
theorem fin11_add_comm (a b : Fin 11) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 11`. -/
theorem fin11_add_zero (a : Fin 11) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 11`. -/
theorem fin11_mul_comm (a b : Fin 11) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 11`. -/
theorem fin11_mul_one (a : Fin 11) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `11`. -/
theorem fin11_add_neg (a : Fin 11) : (a.val + (11 - a.val)) % 11 = 0 := by
  omega
