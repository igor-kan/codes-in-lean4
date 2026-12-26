/-! # alg_fin_mod_17
Additive and multiplicative modular arithmetic laws on `Fin 17`.
-/
/-- Addition modulo `17` is commutative. -/
theorem fin17_add_comm (a b : Fin 17) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 17`. -/
theorem fin17_add_zero (a : Fin 17) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 17`. -/
theorem fin17_mul_comm (a b : Fin 17) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 17`. -/
theorem fin17_mul_one (a : Fin 17) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `17`. -/
theorem fin17_add_neg (a : Fin 17) : (a.val + (17 - a.val)) % 17 = 0 := by
  omega
