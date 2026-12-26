/-! # bv64_demorgan
BitVec 64 bitwise De Morgan and double-complement laws.
-/
theorem bv64_not_not (x : BitVec 64) : ~~~(~~~x) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv64_dm_and (x y : BitVec 64) : ~~~(x &&& y) = (~~~x) ||| (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv64_dm_or (x y : BitVec 64) : ~~~(x ||| y) = (~~~x) &&& (~~~y) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
theorem bv64_and_compl (x : BitVec 64) : x &&& (~~~x) = 0 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [hi]
