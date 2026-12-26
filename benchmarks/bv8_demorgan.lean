/-! # bv8_demorgan
BitVec 8 bitwise De Morgan and double-complement laws.
-/
theorem bv8_not_not (x : BitVec 8) : ~~~(~~~x) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv8_dm_and (x y : BitVec 8) : ~~~(x &&& y) = (~~~x) ||| (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv8_dm_or (x y : BitVec 8) : ~~~(x ||| y) = (~~~x) &&& (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv8_and_compl (x : BitVec 8) : x &&& (~~~x) = 0 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
