/-! # bv4_distributivity
BitVec 4 bitwise distributivity laws.
-/
theorem bv4_and_or_distrib (x y z : BitVec 4) :
    x &&& (y ||| z) = (x &&& y) ||| (x &&& z) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
  cases x.getLsbD i <;> cases y.getLsbD i <;> cases z.getLsbD i <;> rfl
theorem bv4_or_and_distrib (x y z : BitVec 4) :
    x ||| (y &&& z) = (x ||| y) &&& (x ||| z) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
  cases x.getLsbD i <;> cases y.getLsbD i <;> cases z.getLsbD i <;> rfl
