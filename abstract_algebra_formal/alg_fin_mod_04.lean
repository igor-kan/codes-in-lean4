/-! # alg_fin_mod_04
Additive and multiplicative modular arithmetic laws on `Fin 4`.
-/
/-- Addition modulo `4` is commutative. -/
theorem fin4_add_comm (a b : Fin 4) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 4`. -/
theorem fin4_add_zero (a : Fin 4) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 4`. -/
theorem fin4_mul_comm (a b : Fin 4) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 4`. -/
theorem fin4_mul_one (a : Fin 4) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `4`. -/
theorem fin4_add_neg (a : Fin 4) : (a.val + (4 - a.val)) % 4 = 0 := by
  omega
