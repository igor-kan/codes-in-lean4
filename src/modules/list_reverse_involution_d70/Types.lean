namespace RevInvD70.Types
structure RevPlan where
  front : Nat
  back : Nat
def moduleSlug : String := "list_reverse_involution_d70"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end RevInvD70.Types
