namespace ListAllD72.Types
structure AllBook where
  count : Nat
def moduleSlug : String := "list_all_append_d72"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ListAllD72.Types
