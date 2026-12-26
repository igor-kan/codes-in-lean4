/-! # bv16_distributivity
BitVec 16 bitwise distributivity laws.
-/
theorem bv16_and_or_distrib (x y z : BitVec 16) :
    x &&& (y ||| z) = (x &&& y) ||| (x &&& z) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
  cases x.getLsbD i <;> cases y.getLsbD i <;> cases z.getLsbD i <;> rfl
theorem bv16_or_and_distrib (x y z : BitVec 16) :
    x ||| (y &&& z) = (x ||| y) &&& (x ||| z) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
  cases x.getLsbD i <;> cases y.getLsbD i <;> cases z.getLsbD i <;> rfl
