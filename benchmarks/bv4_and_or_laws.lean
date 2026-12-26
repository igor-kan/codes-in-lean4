/-! # bv4_and_or_laws
BitVec 4 AND/OR commutativity, associativity, and idempotence.
-/
theorem bv4_and_self (x : BitVec 4) : x &&& x = x := by simp
theorem bv4_or_self (x : BitVec 4) : x ||| x = x := by simp
theorem bv4_and_comm (x y : BitVec 4) : x &&& y = y &&& x := BitVec.and_comm x y
theorem bv4_or_comm (x y : BitVec 4) : x ||| y = y ||| x := BitVec.or_comm x y
theorem bv4_and_zero (x : BitVec 4) : x &&& 0 = 0 := by simp
theorem bv4_or_zero (x : BitVec 4) : x ||| 0 = x := by simp
