namespace DoubleLinD67.Core
structure DoublePlan where
  n : Nat
  twice : Nat
def double (n : Nat) : Nat := n + n
theorem double_eq_two_mul (n : Nat) : double n = 2 * n := by
  unfold double; omega
theorem double_ge_self (n : Nat) : n <= double n := by
  unfold double; omega
theorem double_injective (a b : Nat) (h : double a = double b) : a = b := by
  unfold double at h; omega
theorem double_zero (n : Nat) (h : n = 0) : double n = 0 := by
  subst h; rfl
end DoubleLinD67.Core
