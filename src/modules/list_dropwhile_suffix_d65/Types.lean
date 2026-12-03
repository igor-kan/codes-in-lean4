namespace DropWhile.Types
structure DropPlan where
  bound : Nat
  kept : Nat
def moduleSlug : String := "list_dropwhile_suffix_d65"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end DropWhile.Types
