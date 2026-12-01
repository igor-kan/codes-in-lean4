namespace EnumIdx.Types
structure EnumPlan where
  start : Nat
  count : Nat
def moduleSlug : String := "list_enumerate_index_d64"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end EnumIdx.Types
