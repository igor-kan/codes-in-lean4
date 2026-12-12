namespace BoolAbsorbD70.Types
structure AbsorbPlan where
  left : Bool
  right : Bool
def moduleSlug : String := "bool_absorption_laws_d70"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end BoolAbsorbD70.Types
