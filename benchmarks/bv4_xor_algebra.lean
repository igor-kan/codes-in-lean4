/-! # bv4_xor_algebra
BitVec 4 XOR group identities.
-/
theorem bv4_xor_self (x : BitVec 4) : x ^^^ x = 0 := by simp
theorem bv4_xor_zero (x : BitVec 4) : x ^^^ 0 = x := by simp
theorem bv4_xor_comm (x y : BitVec 4) : x ^^^ y = y ^^^ x := BitVec.xor_comm x y
theorem bv4_xor_assoc (x y z : BitVec 4) : (x ^^^ y) ^^^ z = x ^^^ (y ^^^ z) := BitVec.xor_assoc x y z
theorem bv4_xor_cancel (x y : BitVec 4) : (x ^^^ y) ^^^ y = x := by
  rw [BitVec.xor_assoc]; simp
