namespace SubCancelD67.PropTests
structure SubPlan where
  a : Nat
  b : Nat
theorem add_cancel_law (a b : Nat) : a + b - b = a := by omega
theorem sub_add_law (a b : Nat) (h : b <= a) : a - b + b = a := by omega
theorem pred_bound_law (n : Nat) : n - 1 <= n := by omega
end SubCancelD67.PropTests
