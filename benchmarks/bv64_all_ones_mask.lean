/-! # bv64_all_ones_mask
BitVec 64 all-ones mask identities.
-/
theorem bv64_and_allOnes (x : BitVec 64) : x &&& BitVec.allOnes 64 = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_and, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv64_or_allOnes (x : BitVec 64) : x ||| BitVec.allOnes 64 = BitVec.allOnes 64 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_or, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv64_xor_allOnes (x : BitVec 64) : x ^^^ BitVec.allOnes 64 = ~~~x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_xor, BitVec.getLsbD_allOnes, BitVec.getLsbD_not]; simp [hi]
theorem bv64_not_zero : ~~~(0 : BitVec 64) = BitVec.allOnes 64 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [BitVec.getLsbD_not, BitVec.getLsbD_allOnes, hi]
