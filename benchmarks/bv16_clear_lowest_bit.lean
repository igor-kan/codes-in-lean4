/-! # bv16_clear_lowest_bit
BitVec 16 low-bit manipulation identities.
-/
theorem bv16_and_self_sub_one_zero : (0 : BitVec 16) &&& ((0 : BitVec 16) - 1) = 0 := by simp
theorem bv16_and_self_sub_one_one : (1 : BitVec 16) &&& ((1 : BitVec 16) - 1) = 0 := by simp
theorem bv16_one_xor_one : (1 : BitVec 16) ^^^ (1 : BitVec 16) = 0 := by simp
theorem bv16_pow2_mask_check : (4 : BitVec 16) &&& ((4 : BitVec 16) - 1) = 0 := by decide
