/-! # bv16_absorption
BitVec 16 Boolean lattice absorption laws.
-/
theorem bv16_absorb_and_or (x y : BitVec 16) : x &&& (x ||| y) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases x.getLsbD i <;> cases y.getLsbD i <;> simp
theorem bv16_absorb_or_and (x y : BitVec 16) : x ||| (x &&& y) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases x.getLsbD i <;> cases y.getLsbD i <;> simp
