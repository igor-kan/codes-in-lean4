namespace RevInv.Types
structure RevPlan where
  len : Nat
  steps : Nat
def moduleSlug : String := "list_reverse_involution_d66"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end RevInv.Types
