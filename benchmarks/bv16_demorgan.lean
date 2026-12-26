/-! # bv16_demorgan
BitVec 16 bitwise De Morgan and double-complement laws.
-/
theorem bv16_not_not (x : BitVec 16) : ~~~(~~~x) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv16_dm_and (x y : BitVec 16) : ~~~(x &&& y) = (~~~x) ||| (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv16_dm_or (x y : BitVec 16) : ~~~(x ||| y) = (~~~x) &&& (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv16_and_compl (x : BitVec 16) : x &&& (~~~x) = 0 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
