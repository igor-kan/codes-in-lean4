namespace CtPred.Types
structure CountPlan where
  hits : Nat
  total : Nat
def moduleSlug : String := "list_count_predicate_d64"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end CtPred.Types
