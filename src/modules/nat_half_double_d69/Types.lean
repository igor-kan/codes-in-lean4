namespace HalfDoubleD69.Types
structure HalfPlan where
  value : Nat
  parity : Nat
def moduleSlug : String := "nat_half_double_d69"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end HalfDoubleD69.Types
