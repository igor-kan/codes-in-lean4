/-! # bv32_add_sub_ring
BitVec 32 modular addition/subtraction identities.
-/
theorem bv32_add_zero (x : BitVec 32) : x + 0 = x := by simp
theorem bv32_zero_add (x : BitVec 32) : 0 + x = x := by simp
theorem bv32_add_comm (x y : BitVec 32) : x + y = y + x := BitVec.add_comm x y
theorem bv32_add_assoc (x y z : BitVec 32) : (x + y) + z = x + (y + z) := BitVec.add_assoc x y z
theorem bv32_sub_zero (x : BitVec 32) : x - 0 = x := by simp
