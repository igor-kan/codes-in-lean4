namespace PowSuccD68.Types
structure PowPlan where
  base : Nat
  exponent : Nat
def moduleSlug : String := "nat_pow_succ_d68"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end PowSuccD68.Types
