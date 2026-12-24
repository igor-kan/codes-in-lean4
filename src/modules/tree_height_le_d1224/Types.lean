namespace TreeHt24.Types
inductive BinT (α : Type) where
  | nil : BinT α
  | nd : α -> BinT α -> BinT α -> BinT α
def moduleSlug : String := "tree_height_le_d1224"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end TreeHt24.Types
