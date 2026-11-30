namespace RevInv.Types
structure RevPlan where
  length : Nat
  pivot : Nat
def moduleSlug : String := "list_reverse_involutive_d63"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end RevInv.Types
