namespace MinMaxAbs.Types
structure ClampPlan where
  lo : Nat
  hi : Nat
  value : Nat
def moduleSlug : String := "nat_clamp_interval_d66"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end MinMaxAbs.Types
