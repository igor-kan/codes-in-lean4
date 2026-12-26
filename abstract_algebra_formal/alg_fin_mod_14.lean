/-! # alg_fin_mod_14
Additive and multiplicative modular arithmetic laws on `Fin 14`.
-/
/-- Addition modulo `14` is commutative. -/
theorem fin14_add_comm (a b : Fin 14) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 14`. -/
theorem fin14_add_zero (a : Fin 14) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 14`. -/
theorem fin14_mul_comm (a b : Fin 14) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 14`. -/
theorem fin14_mul_one (a : Fin 14) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `14`. -/
theorem fin14_add_neg (a : Fin 14) : (a.val + (14 - a.val)) % 14 = 0 := by
  omega
