/-! # bv64_twos_complement
BitVec 64 two's complement negation and additive inverse laws.
-/
theorem bv64_neg_eq_not_add_one (x : BitVec 64) : -x = ~~~x + 1 := BitVec.neg_eq_not_add x
theorem bv64_add_neg_self (x : BitVec 64) : x + (-x) = 0 := by
  apply BitVec.eq_of_toNat_eq; simp [BitVec.toNat_add, BitVec.toNat_neg]; omega
theorem bv64_neg_neg (x : BitVec 64) : -(-x) = x := by simp
theorem bv64_sub_self (x : BitVec 64) : x - x = 0 := by simp
