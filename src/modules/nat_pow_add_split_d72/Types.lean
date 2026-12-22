namespace PowAddD72.Types
structure PowBook where
  base : Nat
  exponent : Nat
def moduleSlug : String := "nat_pow_add_split_d72"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end PowAddD72.Types
