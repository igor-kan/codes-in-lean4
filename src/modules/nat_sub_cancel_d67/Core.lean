namespace SubCancelD67.Core
structure SubPlan where
  a : Nat
  b : Nat
theorem add_sub_self (a b : Nat) : a + b - b = a := by omega
theorem sub_add_cancel (a b : Nat) (h : b <= a) : a - b + b = a := by omega
theorem pred_le_self (n : Nat) : n - 1 <= n := by omega
theorem sub_zero_self (a : Nat) : a - 0 = a := by omega
end SubCancelD67.Core
