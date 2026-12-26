/-! # bv8_xor_algebra
BitVec 8 XOR group identities.
-/
theorem bv8_xor_self (x : BitVec 8) : x ^^^ x = 0 := by simp
theorem bv8_xor_zero (x : BitVec 8) : x ^^^ 0 = x := by simp
theorem bv8_xor_comm (x y : BitVec 8) : x ^^^ y = y ^^^ x := BitVec.xor_comm x y
theorem bv8_xor_assoc (x y z : BitVec 8) : (x ^^^ y) ^^^ z = x ^^^ (y ^^^ z) := BitVec.xor_assoc x y z
theorem bv8_xor_cancel (x y : BitVec 8) : (x ^^^ y) ^^^ y = x := by
  rw [BitVec.xor_assoc]; simp
