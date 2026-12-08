namespace ZipMin.Types
structure ZipPlan where
  leftLen : Nat
  rightLen : Nat
  paired : Nat
def moduleSlug : String := "list_zip_length_min_d66"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ZipMin.Types
