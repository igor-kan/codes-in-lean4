/-! # bv16_twos_complement
BitVec 16 two's complement negation and additive inverse laws.
-/
theorem bv16_neg_eq_not_add_one (x : BitVec 16) : -x = ~~~x + 1 := BitVec.neg_eq_not_add x
theorem bv16_add_neg_self (x : BitVec 16) : x + (-x) = 0 := by
  apply BitVec.eq_of_toNat_eq; simp [BitVec.toNat_add, BitVec.toNat_neg]; omega
theorem bv16_neg_neg (x : BitVec 16) : -(-x) = x := by simp
theorem bv16_sub_self (x : BitVec 16) : x - x = 0 := by simp
