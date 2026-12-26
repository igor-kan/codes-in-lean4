/-! # bv32_xor_algebra
BitVec 32 XOR group identities.
-/
theorem bv32_xor_self (x : BitVec 32) : x ^^^ x = 0 := by simp
theorem bv32_xor_zero (x : BitVec 32) : x ^^^ 0 = x := by simp
theorem bv32_xor_comm (x y : BitVec 32) : x ^^^ y = y ^^^ x := BitVec.xor_comm x y
theorem bv32_xor_assoc (x y z : BitVec 32) : (x ^^^ y) ^^^ z = x ^^^ (y ^^^ z) := BitVec.xor_assoc x y z
theorem bv32_xor_cancel (x y : BitVec 32) : (x ^^^ y) ^^^ y = x := by
  rw [BitVec.xor_assoc]; simp
