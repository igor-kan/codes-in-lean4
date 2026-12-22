namespace TreeBoundD72.Types
structure TreeBook where
  size : Nat
  depth : Nat
def moduleSlug : String := "bin_tree_depth_le_size_d72"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end TreeBoundD72.Types
