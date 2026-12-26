/-! # bv16_shift_zero
BitVec 16 shift-by-zero and shift-zero-value identities.
-/
theorem bv16_shl_zero (x : BitVec 16) : x <<< 0 = x := by simp
theorem bv16_ushr_zero (x : BitVec 16) : x >>> 0 = x := by simp
theorem bv16_zero_shl (n : Nat) : (0 : BitVec 16) <<< n = 0 := by simp
theorem bv16_zero_ushr (n : Nat) : (0 : BitVec 16) >>> n = 0 := by simp
