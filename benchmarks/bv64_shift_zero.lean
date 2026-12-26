/-! # bv64_shift_zero
BitVec 64 shift-by-zero and shift-zero-value identities.
-/
theorem bv64_shl_zero (x : BitVec 64) : x <<< 0 = x := by simp
theorem bv64_ushr_zero (x : BitVec 64) : x >>> 0 = x := by simp
theorem bv64_zero_shl (n : Nat) : (0 : BitVec 64) <<< n = 0 := by simp
theorem bv64_zero_ushr (n : Nat) : (0 : BitVec 64) >>> n = 0 := by simp
