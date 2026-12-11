namespace OptMapD69.Types
structure OptPlan where
  present : Bool
  payload : Nat
def moduleSlug : String := "option_map_functor_d69"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end OptMapD69.Types
