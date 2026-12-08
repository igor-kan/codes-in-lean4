namespace TakeDrop.Types
structure SplitPlan where
  kept : Nat
  dropped : Nat
def moduleSlug : String := "list_take_drop_recombine_d66"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end TakeDrop.Types
