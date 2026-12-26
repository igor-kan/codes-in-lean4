/-! # bv64_bitwise_add_decomp
BitVec 64 bitwise sum-and-carry decomposition.
-/
theorem bv64_add_zero_xor (x : BitVec 64) : x ^^^ 0 = x + 0 := by simp
theorem bv64_double_eq_shl_one (x : BitVec 64) : x + x = x <<< 1 := by
  apply BitVec.eq_of_toNat_eq
  simp [BitVec.toNat_add, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
  omega
theorem bv64_sub_eq_add_neg (x y : BitVec 64) : x - y = x + (-y) := by
  apply BitVec.eq_of_toNat_eq
  simp [BitVec.toNat_sub, BitVec.toNat_add, BitVec.toNat_neg]
  omega
