namespace RemFirst.Types
structure RemovePlan where
  target : Nat
  size : Nat
def moduleSlug : String := "list_remove_first_occurrence_d64"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end RemFirst.Types
