/-! # bv8_all_ones_mask
BitVec 8 all-ones mask identities.
-/
theorem bv8_and_allOnes (x : BitVec 8) : x &&& BitVec.allOnes 8 = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_and, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv8_or_allOnes (x : BitVec 8) : x ||| BitVec.allOnes 8 = BitVec.allOnes 8 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_or, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv8_xor_allOnes (x : BitVec 8) : x ^^^ BitVec.allOnes 8 = ~~~x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_xor, BitVec.getLsbD_allOnes, BitVec.getLsbD_not]; simp [hi]
theorem bv8_not_zero : ~~~(0 : BitVec 8) = BitVec.allOnes 8 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [BitVec.getLsbD_not, BitVec.getLsbD_allOnes, hi]
