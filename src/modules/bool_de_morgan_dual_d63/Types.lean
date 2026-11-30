namespace DeMorgan.Types
inductive Gate where
  | andGate
  | orGate
  | notGate
  deriving DecidableEq, Repr
def moduleSlug : String := "bool_de_morgan_dual_d63"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end DeMorgan.Types
