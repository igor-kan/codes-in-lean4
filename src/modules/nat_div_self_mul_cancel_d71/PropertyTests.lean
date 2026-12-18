namespace DivCancelD71.PropTests
theorem self_quotient_law (n : Nat) (h : 0 < n) : n / n = 1 := Nat.div_self h
theorem div_one_law (n : Nat) : n / 1 = n := Nat.div_one n
theorem right_cancel_law (a b : Nat) (h : 0 < b) : (a * b) / b = a :=
  Nat.mul_div_cancel a h
theorem left_cancel_law (a b : Nat) (h : 0 < a) : (a * b) / a = b :=
  Nat.mul_div_cancel_left b h
end DivCancelD71.PropTests
