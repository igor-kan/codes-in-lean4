namespace OptAltD72.Types
structure AltBox where
  first : Option Nat
  second : Option Nat
def moduleSlug : String := "option_alt_assoc_d72"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end OptAltD72.Types
