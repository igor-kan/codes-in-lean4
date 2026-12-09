namespace MulDistribD68.Core
structure DistribPlan where
  a : Nat
  b : Nat
theorem left_distrib (a b c : Nat) : a * (b + c) = a * b + a * c := Nat.mul_add a b c
theorem right_distrib (a b c : Nat) : (a + b) * c = a * c + b * c := Nat.add_mul a b c
theorem one_mul_law (a : Nat) : 1 * a = a := Nat.one_mul a
theorem mul_zero_law (a : Nat) : a * 0 = 0 := Nat.mul_zero a
end MulDistribD68.Core
