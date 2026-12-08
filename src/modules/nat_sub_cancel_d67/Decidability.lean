namespace SubCancelD67.Decidability
structure SubPlan where
  a : Nat
  b : Nat
theorem bench_add : 13 + 6 - 6 = 13 := by decide
theorem bench_sub : 13 - 6 + 6 = 13 := by decide
end SubCancelD67.Decidability
