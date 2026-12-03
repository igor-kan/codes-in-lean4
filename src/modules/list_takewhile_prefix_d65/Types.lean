namespace TakeWhile.Types
structure TakePlan where
  bound : Nat
  kept : Nat
def moduleSlug : String := "list_takewhile_prefix_d65"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end TakeWhile.Types
