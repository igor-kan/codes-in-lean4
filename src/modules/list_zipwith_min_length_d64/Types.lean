namespace ZipMin.Types
structure ZipPlan where
  left : Nat
  right : Nat
def moduleSlug : String := "list_zipwith_min_length_d64"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ZipMin.Types
