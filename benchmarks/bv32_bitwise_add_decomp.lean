/-! # bv32_bitwise_add_decomp
BitVec 32 bitwise sum-and-carry decomposition.
-/
theorem bv32_add_zero_xor (x : BitVec 32) : x ^^^ 0 = x + 0 := by simp
theorem bv32_double_eq_shl_one (x : BitVec 32) : x + x = x <<< 1 := by
  apply BitVec.eq_of_toNat_eq
  simp [BitVec.toNat_add, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
  omega
theorem bv32_sub_eq_add_neg (x y : BitVec 32) : x - y = x + (-y) := by
  apply BitVec.eq_of_toNat_eq
  simp [BitVec.toNat_sub, BitVec.toNat_add, BitVec.toNat_neg]
  omega
