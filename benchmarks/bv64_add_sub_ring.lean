/-! # bv64_add_sub_ring
BitVec 64 modular addition/subtraction identities.
-/
theorem bv64_add_zero (x : BitVec 64) : x + 0 = x := by simp
theorem bv64_zero_add (x : BitVec 64) : 0 + x = x := by simp
theorem bv64_add_comm (x y : BitVec 64) : x + y = y + x := BitVec.add_comm x y
theorem bv64_add_assoc (x y z : BitVec 64) : (x + y) + z = x + (y + z) := BitVec.add_assoc x y z
theorem bv64_sub_zero (x : BitVec 64) : x - 0 = x := by simp
