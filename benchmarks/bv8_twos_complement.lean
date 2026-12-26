/-! # bv8_twos_complement
BitVec 8 two's complement negation and additive inverse laws.
-/
theorem bv8_neg_eq_not_add_one (x : BitVec 8) : -x = ~~~x + 1 := BitVec.neg_eq_not_add x
theorem bv8_add_neg_self (x : BitVec 8) : x + (-x) = 0 := by
  apply BitVec.eq_of_toNat_eq; simp [BitVec.toNat_add, BitVec.toNat_neg]; omega
theorem bv8_neg_neg (x : BitVec 8) : -(-x) = x := by simp
theorem bv8_sub_self (x : BitVec 8) : x - x = 0 := by simp
