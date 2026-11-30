namespace ScanLen.Types
structure ScanPlan where
  initial : Nat
  steps : Nat
def moduleSlug : String := "list_scanl_length_d63"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ScanLen.Types
