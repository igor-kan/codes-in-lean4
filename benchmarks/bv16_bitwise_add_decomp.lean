/-! # bv16_bitwise_add_decomp
BitVec 16 bitwise sum-and-carry decomposition.
-/
theorem bv16_add_zero_xor (x : BitVec 16) : x ^^^ 0 = x + 0 := by simp
theorem bv16_double_eq_shl_one (x : BitVec 16) : x + x = x <<< 1 := by
  apply BitVec.eq_of_toNat_eq
  simp [BitVec.toNat_add, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
  omega
theorem bv16_sub_eq_add_neg (x y : BitVec 16) : x - y = x + (-y) := by
  apply BitVec.eq_of_toNat_eq
  simp [BitVec.toNat_sub, BitVec.toNat_add, BitVec.toNat_neg]
  omega
