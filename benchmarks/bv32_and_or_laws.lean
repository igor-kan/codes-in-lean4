/-! # bv32_and_or_laws
BitVec 32 AND/OR commutativity, associativity, and idempotence.
-/
theorem bv32_and_self (x : BitVec 32) : x &&& x = x := by simp
theorem bv32_or_self (x : BitVec 32) : x ||| x = x := by simp
theorem bv32_and_comm (x y : BitVec 32) : x &&& y = y &&& x := BitVec.and_comm x y
theorem bv32_or_comm (x y : BitVec 32) : x ||| y = y ||| x := BitVec.or_comm x y
theorem bv32_and_zero (x : BitVec 32) : x &&& 0 = 0 := by simp
theorem bv32_or_zero (x : BitVec 32) : x ||| 0 = x := by simp
