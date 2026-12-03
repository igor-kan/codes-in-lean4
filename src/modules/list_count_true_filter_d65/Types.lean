namespace CountFilter.Types
structure CountPlan where
  trues : Nat
  total : Nat
def moduleSlug : String := "list_count_true_filter_d65"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end CountFilter.Types
