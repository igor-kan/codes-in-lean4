/-! # bv8_absorption
BitVec 8 Boolean lattice absorption laws.
-/
theorem bv8_absorb_and_or (x y : BitVec 8) : x &&& (x ||| y) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases x.getLsbD i <;> cases y.getLsbD i <;> simp
theorem bv8_absorb_or_and (x y : BitVec 8) : x ||| (x &&& y) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases x.getLsbD i <;> cases y.getLsbD i <;> simp
