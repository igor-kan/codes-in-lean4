/-! # bv4_demorgan
BitVec 4 bitwise De Morgan and double-complement laws.
-/
theorem bv4_not_not (x : BitVec 4) : ~~~(~~~x) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv4_dm_and (x y : BitVec 4) : ~~~(x &&& y) = (~~~x) ||| (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv4_dm_or (x y : BitVec 4) : ~~~(x ||| y) = (~~~x) &&& (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv4_and_compl (x : BitVec 4) : x &&& (~~~x) = 0 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
