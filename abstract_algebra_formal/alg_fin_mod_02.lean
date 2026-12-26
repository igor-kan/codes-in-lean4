/-! # alg_fin_mod_02
Additive and multiplicative modular arithmetic laws on `Fin 2`.
-/
/-- Addition modulo `2` is commutative. -/
theorem fin2_add_comm (a b : Fin 2) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 2`. -/
theorem fin2_add_zero (a : Fin 2) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 2`. -/
theorem fin2_mul_comm (a b : Fin 2) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 2`. -/
theorem fin2_mul_one (a : Fin 2) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `2`. -/
theorem fin2_add_neg (a : Fin 2) : (a.val + (2 - a.val)) % 2 = 0 := by
  omega
