/-! # bv16_add_sub_ring
BitVec 16 modular addition/subtraction identities.
-/
theorem bv16_add_zero (x : BitVec 16) : x + 0 = x := by simp
theorem bv16_zero_add (x : BitVec 16) : 0 + x = x := by simp
theorem bv16_add_comm (x y : BitVec 16) : x + y = y + x := BitVec.add_comm x y
theorem bv16_add_assoc (x y z : BitVec 16) : (x + y) + z = x + (y + z) := BitVec.add_assoc x y z
theorem bv16_sub_zero (x : BitVec 16) : x - 0 = x := by simp
