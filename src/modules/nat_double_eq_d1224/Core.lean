namespace NatDbl24.Core
def dbl (n : Nat) : Nat := n + n
theorem dbl_eq_two_mul (n : Nat) : dbl n = 2 * n := by
  unfold dbl; omega
theorem le_dbl (n : Nat) : n <= dbl n := by
  unfold dbl; omega
theorem dbl_add (a b : Nat) : dbl (a + b) = dbl a + dbl b := by
  unfold dbl; omega
end NatDbl24.Core
