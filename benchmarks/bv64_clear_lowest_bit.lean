/-! # bv64_clear_lowest_bit
BitVec 64 low-bit manipulation identities.
-/
theorem bv64_and_self_sub_one_zero : (0 : BitVec 64) &&& ((0 : BitVec 64) - 1) = 0 := by simp
theorem bv64_and_self_sub_one_one : (1 : BitVec 64) &&& ((1 : BitVec 64) - 1) = 0 := by simp
theorem bv64_one_xor_one : (1 : BitVec 64) ^^^ (1 : BitVec 64) = 0 := by simp
theorem bv64_pow2_mask_check : (4 : BitVec 64) &&& ((4 : BitVec 64) - 1) = 0 := by decide
