/-! # bv4_all_ones_mask
BitVec 4 all-ones mask identities.
-/
theorem bv4_and_allOnes (x : BitVec 4) : x &&& BitVec.allOnes 4 = x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_and, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv4_or_allOnes (x : BitVec 4) : x ||| BitVec.allOnes 4 = BitVec.allOnes 4 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_or, BitVec.getLsbD_allOnes]; simp [hi]
theorem bv4_xor_allOnes (x : BitVec 4) : x ^^^ BitVec.allOnes 4 = ~~~x := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_xor, BitVec.getLsbD_allOnes, BitVec.getLsbD_not]; simp [hi]
theorem bv4_not_zero : ~~~(0 : BitVec 4) = BitVec.allOnes 4 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi; simp [BitVec.getLsbD_not, BitVec.getLsbD_allOnes, hi]
