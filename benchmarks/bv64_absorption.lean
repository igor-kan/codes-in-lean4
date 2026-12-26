/-! # bv64_absorption
BitVec 64 Boolean lattice absorption laws.
-/
theorem bv64_absorb_and_or (x y : BitVec 64) : x &&& (x ||| y) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases x.getLsbD i <;> cases y.getLsbD i <;> simp
theorem bv64_absorb_or_and (x y : BitVec 64) : x ||| (x &&& y) = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp; cases x.getLsbD i <;> cases y.getLsbD i <;> simp
