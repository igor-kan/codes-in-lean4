namespace MulDistribD68.PropTests
theorem left_law (a b c : Nat) : a * (b + c) = a * b + a * c := Nat.mul_add a b c
theorem right_law (a b c : Nat) : (a + b) * c = a * c + b * c := Nat.add_mul a b c
theorem zero_law (a : Nat) : a * 0 = 0 := Nat.mul_zero a
end MulDistribD68.PropTests
