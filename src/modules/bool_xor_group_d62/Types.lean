namespace XorGroup.Types
inductive Parity where
  | even
  | odd
  deriving DecidableEq, Repr
def moduleSlug : String := "bool_xor_group_d62"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end XorGroup.Types
