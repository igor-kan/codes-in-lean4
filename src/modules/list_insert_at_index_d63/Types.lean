namespace InsAt.Types
structure InsertAtPlan where
  index : Nat
  value : Nat
def moduleSlug : String := "list_insert_at_index_d63"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end InsAt.Types
