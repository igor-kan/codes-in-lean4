namespace FactPos.Types
structure FactPlan where
  order : Nat
  value : Nat
def moduleSlug : String := "nat_factorial_positivity_d64"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end FactPos.Types
