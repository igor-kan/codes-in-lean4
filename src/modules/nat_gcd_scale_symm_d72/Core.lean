namespace GcdSymmD72.Core
theorem gcd_zero_right_law (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n
theorem gcd_self_law (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n
theorem gcd_comm_law (a b : Nat) : Nat.gcd a b = Nat.gcd b a := Nat.gcd_comm a b
theorem gcd_mul_left_law (k a b : Nat) :
    Nat.gcd (k * a) (k * b) = k * Nat.gcd a b := Nat.gcd_mul_left k a b
end GcdSymmD72.Core
