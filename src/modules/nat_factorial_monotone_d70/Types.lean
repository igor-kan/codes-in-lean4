namespace FactMonoD70.Types
structure FactPlan where
  arg : Nat
  value : Nat
def moduleSlug : String := "nat_factorial_monotone_d70"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end FactMonoD70.Types
