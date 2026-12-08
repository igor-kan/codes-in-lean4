namespace SubCancelD67.UnitTests
structure SubPlan where
  a : Nat
  b : Nat
theorem add_sub_ground : 10 + 4 - 4 = 10 := by decide
theorem sub_add_ground : 10 - 4 + 4 = 10 := by decide
theorem pred_ground : 9 - 1 <= 9 := by decide
end SubCancelD67.UnitTests
