namespace ProdRev.Types
structure ProdPlan where
  len : Nat
  value : Nat
def moduleSlug : String := "list_product_reverse_d66"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ProdRev.Types
