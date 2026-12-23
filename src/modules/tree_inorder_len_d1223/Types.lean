namespace TreeLen.Types
inductive NodeTree (α : Type) where
  | empty : NodeTree α
  | branch : α -> NodeTree α -> NodeTree α -> NodeTree α
def moduleSlug : String := "tree_inorder_len_d1223"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end TreeLen.Types
