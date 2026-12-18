namespace DivCancelD71.Core
structure DivPlan where
  dividend : Nat
  divisor : Nat
theorem div_self_pos (n : Nat) (h : 0 < n) : n / n = 1 := Nat.div_self h
theorem div_one_right (n : Nat) : n / 1 = n := Nat.div_one n
theorem mul_div_cancel_right (a b : Nat) (h : 0 < b) : (a * b) / b = a :=
  Nat.mul_div_cancel a h
theorem mul_div_cancel_left_pos (a b : Nat) (h : 0 < a) : (a * b) / a = b :=
  Nat.mul_div_cancel_left b h
end DivCancelD71.Core
