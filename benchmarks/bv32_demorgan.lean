/-! # bv32_demorgan
BitVec 32 bitwise De Morgan and double-complement laws.
-/
theorem bv32_not_not (x : BitVec 32) : ~~~(~~~x) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv32_dm_and (x y : BitVec 32) : ~~~(x &&& y) = (~~~x) ||| (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv32_dm_or (x y : BitVec 32) : ~~~(x ||| y) = (~~~x) &&& (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv32_and_compl (x : BitVec 32) : x &&& (~~~x) = 0 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
