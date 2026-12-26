/-! # bv64_xor_algebra
BitVec 64 XOR group identities.
-/
theorem bv64_xor_self (x : BitVec 64) : x ^^^ x = 0 := by simp
theorem bv64_xor_zero (x : BitVec 64) : x ^^^ 0 = x := by simp
theorem bv64_xor_comm (x y : BitVec 64) : x ^^^ y = y ^^^ x := BitVec.xor_comm x y
theorem bv64_xor_assoc (x y z : BitVec 64) : (x ^^^ y) ^^^ z = x ^^^ (y ^^^ z) := BitVec.xor_assoc x y z
theorem bv64_xor_cancel (x y : BitVec 64) : (x ^^^ y) ^^^ y = x := by
  rw [BitVec.xor_assoc]; simp
