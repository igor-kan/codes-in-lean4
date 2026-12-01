namespace FlAtN.Types
structure FlattenPlan where
  outer : Nat
  inner : Nat
def moduleSlug : String := "list_flatten_length_d64"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end FlAtN.Types
