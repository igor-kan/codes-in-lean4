/-! # bv4_clear_lowest_bit
BitVec 4 low-bit manipulation identities.
-/
theorem bv4_and_self_sub_one_zero : (0 : BitVec 4) &&& ((0 : BitVec 4) - 1) = 0 := by simp
theorem bv4_and_self_sub_one_one : (1 : BitVec 4) &&& ((1 : BitVec 4) - 1) = 0 := by simp
theorem bv4_one_xor_one : (1 : BitVec 4) ^^^ (1 : BitVec 4) = 0 := by simp
theorem bv4_pow2_mask_check : (4 : BitVec 4) &&& ((4 : BitVec 4) - 1) = 0 := by decide
