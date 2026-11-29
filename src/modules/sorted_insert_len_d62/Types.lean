namespace InsLen.Types
structure InsertPlan where
  value : Nat
  width : Nat
def moduleSlug : String := "sorted_insert_len_d62"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end InsLen.Types
