namespace SumMapD73.Types
structure SumBook where
  constant : Nat
  count : Nat
def moduleSlug : String := "list_sum_map_const_d73"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end SumMapD73.Types
