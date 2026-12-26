/-! # bv4_add_sub_ring
BitVec 4 modular addition/subtraction identities.
-/
theorem bv4_add_zero (x : BitVec 4) : x + 0 = x := by simp
theorem bv4_zero_add (x : BitVec 4) : 0 + x = x := by simp
theorem bv4_add_comm (x y : BitVec 4) : x + y = y + x := BitVec.add_comm x y
theorem bv4_add_assoc (x y z : BitVec 4) : (x + y) + z = x + (y + z) := BitVec.add_assoc x y z
theorem bv4_sub_zero (x : BitVec 4) : x - 0 = x := by simp
