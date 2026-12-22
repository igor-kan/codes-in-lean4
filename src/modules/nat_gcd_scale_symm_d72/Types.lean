namespace GcdSymmD72.Types
structure GcdBook where
  a : Nat
  b : Nat
def moduleSlug : String := "nat_gcd_scale_symm_d72"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end GcdSymmD72.Types
