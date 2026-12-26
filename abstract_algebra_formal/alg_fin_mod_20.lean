/-! # alg_fin_mod_20
Additive and multiplicative modular arithmetic laws on `Fin 20`.
-/
/-- Addition modulo `20` is commutative. -/
theorem fin20_add_comm (a b : Fin 20) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 20`. -/
theorem fin20_add_zero (a : Fin 20) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 20`. -/
theorem fin20_mul_comm (a b : Fin 20) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 20`. -/
theorem fin20_mul_one (a : Fin 20) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `20`. -/
theorem fin20_add_neg (a : Fin 20) : (a.val + (20 - a.val)) % 20 = 0 := by
  omega
