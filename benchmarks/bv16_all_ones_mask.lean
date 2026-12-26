/-! # bv16_all_ones_mask
BitVec 16 all-ones mask identities.
-/
theorem bv16_and_allOnes (x : BitVec 16) : x &&& BitVec.allOnes 16 = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_and, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv16_or_allOnes (x : BitVec 16) : x ||| BitVec.allOnes 16 = BitVec.allOnes 16 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_or, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv16_xor_allOnes (x : BitVec 16) : x ^^^ BitVec.allOnes 16 = ~~~x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_xor, BitVec.getLsbD_allOnes, BitVec.getLsbD_not]; simp [hi]
theorem bv16_not_zero : ~~~(0 : BitVec 16) = BitVec.allOnes 16 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [BitVec.getLsbD_not, BitVec.getLsbD_allOnes, hi]
