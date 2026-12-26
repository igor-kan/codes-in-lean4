/-! # alg_fin_mod_07
Additive and multiplicative modular arithmetic laws on `Fin 7`.
-/
/-- Addition modulo `7` is commutative. -/
theorem fin7_add_comm (a b : Fin 7) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 7`. -/
theorem fin7_add_zero (a : Fin 7) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 7`. -/
theorem fin7_mul_comm (a b : Fin 7) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 7`. -/
theorem fin7_mul_one (a : Fin 7) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `7`. -/
theorem fin7_add_neg (a : Fin 7) : (a.val + (7 - a.val)) % 7 = 0 := by
  omega
