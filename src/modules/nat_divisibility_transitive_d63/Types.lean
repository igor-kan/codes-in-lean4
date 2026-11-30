namespace DvdTrans.Types
structure DvdPlan where
  dividend : Nat
  divisor : Nat
def moduleSlug : String := "nat_divisibility_transitive_d63"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end DvdTrans.Types
