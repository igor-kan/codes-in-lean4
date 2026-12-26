/-! # bv16_xor_algebra
BitVec 16 XOR group identities.
-/
theorem bv16_xor_self (x : BitVec 16) : x ^^^ x = 0 := by simp
theorem bv16_xor_zero (x : BitVec 16) : x ^^^ 0 = x := by simp
theorem bv16_xor_comm (x y : BitVec 16) : x ^^^ y = y ^^^ x := BitVec.xor_comm x y
theorem bv16_xor_assoc (x y z : BitVec 16) : (x ^^^ y) ^^^ z = x ^^^ (y ^^^ z) := BitVec.xor_assoc x y z
theorem bv16_xor_cancel (x y : BitVec 16) : (x ^^^ y) ^^^ y = x := by
  rw [BitVec.xor_assoc]; simp
