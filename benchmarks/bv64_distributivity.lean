/-! # bv64_distributivity
BitVec 64 bitwise distributivity laws.
-/
theorem bv64_and_or_distrib (x y z : BitVec 64) :
    x &&& (y ||| z) = (x &&& y) ||| (x &&& z) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
  cases x.getLsbD i <;> cases y.getLsbD i <;> cases z.getLsbD i <;> rfl
theorem bv64_or_and_distrib (x y z : BitVec 64) :
    x ||| (y &&& z) = (x ||| y) &&& (x ||| z) := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp
  cases x.getLsbD i <;> cases y.getLsbD i <;> cases z.getLsbD i <;> rfl
