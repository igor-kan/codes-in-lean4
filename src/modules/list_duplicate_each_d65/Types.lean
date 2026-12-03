namespace DupEach.Types
structure DupPlan where
  inputLen : Nat
  outputLen : Nat
def moduleSlug : String := "list_duplicate_each_d65"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end DupEach.Types
