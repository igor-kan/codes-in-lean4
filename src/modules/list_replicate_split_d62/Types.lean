namespace RepSplit.Types
structure RepSpec where
  count : Nat
  value : Nat
def moduleSlug : String := "list_replicate_split_d62"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end RepSplit.Types
