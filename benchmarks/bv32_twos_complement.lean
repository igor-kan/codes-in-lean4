/-! # bv32_twos_complement
BitVec 32 two's complement negation and additive inverse laws.
-/
theorem bv32_neg_eq_not_add_one (x : BitVec 32) : -x = ~~~x + 1 := BitVec.neg_eq_not_add x
theorem bv32_add_neg_self (x : BitVec 32) : x + (-x) = 0 := by
  apply BitVec.eq_of_toNat_eq; simp [BitVec.toNat_add, BitVec.toNat_neg]; omega
theorem bv32_neg_neg (x : BitVec 32) : -(-x) = x := by simp
theorem bv32_sub_self (x : BitVec 32) : x - x = 0 := by simp
