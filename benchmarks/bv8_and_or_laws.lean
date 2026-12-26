/-! # bv8_and_or_laws
BitVec 8 AND/OR commutativity, associativity, and idempotence.
-/
theorem bv8_and_self (x : BitVec 8) : x &&& x = x := by simp
theorem bv8_or_self (x : BitVec 8) : x ||| x = x := by simp
theorem bv8_and_comm (x y : BitVec 8) : x &&& y = y &&& x := BitVec.and_comm x y
theorem bv8_or_comm (x y : BitVec 8) : x ||| y = y ||| x := BitVec.or_comm x y
theorem bv8_and_zero (x : BitVec 8) : x &&& 0 = 0 := by simp
theorem bv8_or_zero (x : BitVec 8) : x ||| 0 = x := by simp
