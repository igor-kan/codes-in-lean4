/-! # bv32_clear_lowest_bit
BitVec 32 low-bit manipulation identities.
-/
theorem bv32_and_self_sub_one_zero : (0 : BitVec 32) &&& ((0 : BitVec 32) - 1) = 0 := by simp
theorem bv32_and_self_sub_one_one : (1 : BitVec 32) &&& ((1 : BitVec 32) - 1) = 0 := by simp
theorem bv32_one_xor_one : (1 : BitVec 32) ^^^ (1 : BitVec 32) = 0 := by simp
theorem bv32_pow2_mask_check : (4 : BitVec 32) &&& ((4 : BitVec 32) - 1) = 0 := by decide
