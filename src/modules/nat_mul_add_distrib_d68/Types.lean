namespace MulDistribD68.Types
structure DistribPlan where
  a : Nat
  b : Nat
def moduleSlug : String := "nat_mul_add_distrib_d68"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end MulDistribD68.Types
