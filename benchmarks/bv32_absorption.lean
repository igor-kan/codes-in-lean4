/-! # bv32_absorption
BitVec 32 Boolean lattice absorption laws.
-/
theorem bv32_absorb_and_or (x y : BitVec 32) : x &&& (x ||| y) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases x.getLsbD i <;> cases y.getLsbD i <;> simp
theorem bv32_absorb_or_and (x y : BitVec 32) : x ||| (x &&& y) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases x.getLsbD i <;> cases y.getLsbD i <;> simp
