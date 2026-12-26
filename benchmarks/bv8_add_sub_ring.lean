/-! # bv8_add_sub_ring
BitVec 8 modular addition/subtraction identities.
-/
theorem bv8_add_zero (x : BitVec 8) : x + 0 = x := by simp
theorem bv8_zero_add (x : BitVec 8) : 0 + x = x := by simp
theorem bv8_add_comm (x y : BitVec 8) : x + y = y + x := BitVec.add_comm x y
theorem bv8_add_assoc (x y z : BitVec 8) : (x + y) + z = x + (y + z) := BitVec.add_assoc x y z
theorem bv8_sub_zero (x : BitVec 8) : x - 0 = x := by simp
