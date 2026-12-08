namespace DoubleLinD67.PropTests
structure DoublePlan where
  n : Nat
  twice : Nat
def double (n : Nat) : Nat := n + n
theorem product_law (n : Nat) : double n = 2 * n := by
  unfold double; omega
theorem lower_law (n : Nat) : n <= double n := by
  unfold double; omega
theorem injective_law (a b : Nat) (h : double a = double b) : a = b := by
  unfold double at h; omega
end DoubleLinD67.PropTests
