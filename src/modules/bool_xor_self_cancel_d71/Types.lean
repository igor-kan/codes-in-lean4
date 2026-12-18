namespace BoolXorD71.Types
structure XorPlan where
  left : Bool
  right : Bool
def moduleSlug : String := "bool_xor_self_cancel_d71"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end BoolXorD71.Types
