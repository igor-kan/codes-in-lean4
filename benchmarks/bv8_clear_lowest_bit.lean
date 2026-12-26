/-! # bv8_clear_lowest_bit
BitVec 8 low-bit manipulation identities.
-/
theorem bv8_and_self_sub_one_zero : (0 : BitVec 8) &&& ((0 : BitVec 8) - 1) = 0 := by simp
theorem bv8_and_self_sub_one_one : (1 : BitVec 8) &&& ((1 : BitVec 8) - 1) = 0 := by simp
theorem bv8_one_xor_one : (1 : BitVec 8) ^^^ (1 : BitVec 8) = 0 := by simp
theorem bv8_pow2_mask_check : (4 : BitVec 8) &&& ((4 : BitVec 8) - 1) = 0 := by decide
