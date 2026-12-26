/-! # alg_fin_mod_18
Additive and multiplicative modular arithmetic laws on `Fin 18`.
-/
/-- Addition modulo `18` is commutative. -/
theorem fin18_add_comm (a b : Fin 18) : (a + b).val = (b + a).val := by
  simp [Fin.val_add, Nat.add_comm]

/-- Additive identity `0` on `Fin 18`. -/
theorem fin18_add_zero (a : Fin 18) : a + 0 = a := by
  ext; simp [Fin.val_add, Nat.mod_eq_of_lt a.isLt]

/-- Multiplicative commutativity on `Fin 18`. -/
theorem fin18_mul_comm (a b : Fin 18) : (a * b).val = (b * a).val := by
  simp [Fin.val_mul, Nat.mul_comm]

/-- Multiplicative identity `1` on `Fin 18`. -/
theorem fin18_mul_one (a : Fin 18) : a * 1 = a := by
  ext; simp [Fin.val_mul, Nat.mod_eq_of_lt a.isLt]

/-- Negation plus self is zero modulo `18`. -/
theorem fin18_add_neg (a : Fin 18) : (a.val + (18 - a.val)) % 18 = 0 := by
  omega
