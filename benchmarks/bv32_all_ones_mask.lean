/-! # bv32_all_ones_mask
BitVec 32 all-ones mask identities.
-/
theorem bv32_and_allOnes (x : BitVec 32) : x &&& BitVec.allOnes 32 = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_and, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv32_or_allOnes (x : BitVec 32) : x ||| BitVec.allOnes 32 = BitVec.allOnes 32 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_or, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv32_xor_allOnes (x : BitVec 32) : x ^^^ BitVec.allOnes 32 = ~~~x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_xor, BitVec.getLsbD_allOnes, BitVec.getLsbD_not]; simp [hi]
theorem bv32_not_zero : ~~~(0 : BitVec 32) = BitVec.allOnes 32 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [BitVec.getLsbD_not, BitVec.getLsbD_allOnes, hi]
