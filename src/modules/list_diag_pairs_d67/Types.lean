namespace DiagPairsD67.Types
structure PairPlan where
  len : Nat
  pairs : Nat
def moduleSlug : String := "list_diag_pairs_d67"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end DiagPairsD67.Types
