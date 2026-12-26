/-! # bv4_shift_zero
BitVec 4 shift-by-zero and shift-zero-value identities.
-/
theorem bv4_shl_zero (x : BitVec 4) : x <<< 0 = x := by simp
theorem bv4_ushr_zero (x : BitVec 4) : x >>> 0 = x := by simp
theorem bv4_zero_shl (n : Nat) : (0 : BitVec 4) <<< n = 0 := by simp
theorem bv4_zero_ushr (n : Nat) : (0 : BitVec 4) >>> n = 0 := by simp
