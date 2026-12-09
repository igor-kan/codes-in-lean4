namespace MapLenD68.Types
structure MapPlan where
  len : Nat
  mapped : Nat
def moduleSlug : String := "list_map_length_d68"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end MapLenD68.Types
