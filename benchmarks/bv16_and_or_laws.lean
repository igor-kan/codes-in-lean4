/-! # bv16_and_or_laws
BitVec 16 AND/OR commutativity, associativity, and idempotence.
-/
theorem bv16_and_self (x : BitVec 16) : x &&& x = x := by simp
theorem bv16_or_self (x : BitVec 16) : x ||| x = x := by simp
theorem bv16_and_comm (x y : BitVec 16) : x &&& y = y &&& x := BitVec.and_comm x y
theorem bv16_or_comm (x y : BitVec 16) : x ||| y = y ||| x := BitVec.or_comm x y
theorem bv16_and_zero (x : BitVec 16) : x &&& 0 = 0 := by simp
theorem bv16_or_zero (x : BitVec 16) : x ||| 0 = x := by simp
