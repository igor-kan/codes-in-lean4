namespace TakeLenD68.Types
structure TakePlan where
  n : Nat
  taken : Nat
def moduleSlug : String := "list_take_length_d68"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end TakeLenD68.Types
