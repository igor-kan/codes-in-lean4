namespace PowTwoGrow.Types
structure PowPlan where
  exponent : Nat
  value : Nat
def moduleSlug : String := "nat_pow_two_growth_d65"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end PowTwoGrow.Types
