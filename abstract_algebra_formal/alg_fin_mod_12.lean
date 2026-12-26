/-! # alg_fin_mod_12
Additive and multiplicative modular arithmetic laws on `Fin 12`.
-/
/-- Addition modulo `12` is commutative. -/
theorem fin12_add_comm (a b : Fin 12) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 12`. -/
theorem fin12_add_zero (a : Fin 12) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 12`. -/
theorem fin12_mul_comm (a b : Fin 12) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 12`. -/
theorem fin12_mul_one (a : Fin 12) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `12`. -/
theorem fin12_add_neg (a : Fin 12) : (a.val + (12 - a.val)) % 12 = 0 := by
  omega
