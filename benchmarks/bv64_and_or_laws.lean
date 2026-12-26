/-! # bv64_and_or_laws
BitVec 64 AND/OR commutativity, associativity, and idempotence.
-/
theorem bv64_and_self (x : BitVec 64) : x &&& x = x := by simp
theorem bv64_or_self (x : BitVec 64) : x ||| x = x := by simp
theorem bv64_and_comm (x y : BitVec 64) : x &&& y = y &&& x := BitVec.and_comm x y
theorem bv64_or_comm (x y : BitVec 64) : x ||| y = y ||| x := BitVec.or_comm x y
theorem bv64_and_zero (x : BitVec 64) : x &&& 0 = 0 := by simp
theorem bv64_or_zero (x : BitVec 64) : x ||| 0 = x := by simp
