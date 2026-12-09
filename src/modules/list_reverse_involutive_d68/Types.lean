namespace RevInvD68.Types
structure RevPlan where
  len : Nat
  first : Nat
def moduleSlug : String := "list_reverse_involutive_d68"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end RevInvD68.Types
