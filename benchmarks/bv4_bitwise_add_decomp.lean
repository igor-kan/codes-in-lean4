/-! # bv4_bitwise_add_decomp
BitVec 4 bitwise sum-and-carry decomposition.
-/
theorem bv4_add_zero_xor (x : BitVec 4) : x ^^^ 0 = x + 0 := by simp
theorem bv4_double_eq_shl_one (x : BitVec 4) : x + x = x <<< 1 := by
  apply BitVec.eq_of_toNat_eq
  simp [BitVec.toNat_add, BitVec.toNat_shiftLeft, Nat.shiftLeft_eq]
  omega
theorem bv4_sub_eq_add_neg (x y : BitVec 4) : x - y = x + (-y) := by
  apply BitVec.eq_of_toNat_eq
  simp [BitVec.toNat_sub, BitVec.toNat_add, BitVec.toNat_neg]
  omega
