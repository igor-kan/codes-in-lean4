/-! # bv32_shift_zero
BitVec 32 shift-by-zero and shift-zero-value identities.
-/
theorem bv32_shl_zero (x : BitVec 32) : x <<< 0 = x := by simp
theorem bv32_ushr_zero (x : BitVec 32) : x >>> 0 = x := by simp
theorem bv32_zero_shl (n : Nat) : (0 : BitVec 32) <<< n = 0 := by simp
theorem bv32_zero_ushr (n : Nat) : (0 : BitVec 32) >>> n = 0 := by simp
