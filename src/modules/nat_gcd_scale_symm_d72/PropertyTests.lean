namespace GcdSymmD72.PropTests
theorem zero_law (n : Nat) : Nat.gcd n 0 = n := Nat.gcd_zero_right n
theorem self_law (n : Nat) : Nat.gcd n n = n := Nat.gcd_self n
theorem comm_law (a b : Nat) : Nat.gcd a b = Nat.gcd b a := Nat.gcd_comm a b
theorem scale_law (k a b : Nat) :
    Nat.gcd (k * a) (k * b) = k * Nat.gcd a b := Nat.gcd_mul_left k a b
end GcdSymmD72.PropTests
