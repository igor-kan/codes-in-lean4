namespace PowSuccD68.PropTests
theorem succ_law (a n : Nat) : a ^ (n + 1) = a ^ n * a := Nat.pow_succ a n
theorem one_law (a : Nat) : a ^ 1 = a := Nat.pow_one a
theorem zero_law (a : Nat) : a ^ 0 = 1 := rfl
end PowSuccD68.PropTests
