/-! # bv8_shift_zero
BitVec 8 shift-by-zero and shift-zero-value identities.
-/
theorem bv8_shl_zero (x : BitVec 8) : x <<< 0 = x := by simp
theorem bv8_ushr_zero (x : BitVec 8) : x >>> 0 = x := by simp
theorem bv8_zero_shl (n : Nat) : (0 : BitVec 8) <<< n = 0 := by simp
theorem bv8_zero_ushr (n : Nat) : (0 : BitVec 8) >>> n = 0 := by simp
