/-! # bv4_twos_complement
BitVec 4 two's complement negation and additive inverse laws.
-/
theorem bv4_neg_eq_not_add_one (x : BitVec 4) : -x = ~~~x + 1 := BitVec.neg_eq_not_add x
theorem bv4_add_neg_self (x : BitVec 4) : x + (-x) = 0 := by
  apply BitVec.eq_of_toNat_eq; simp [BitVec.toNat_add, BitVec.toNat_neg]; omega
theorem bv4_neg_neg (x : BitVec 4) : -(-x) = x := by simp
theorem bv4_sub_self (x : BitVec 4) : x - x = 0 := by simp
