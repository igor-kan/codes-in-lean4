namespace ConstListD67.Types
structure ConstPlan where
  n : Nat
  v : Nat
def moduleSlug : String := "list_const_sum_d67"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ConstListD67.Types
