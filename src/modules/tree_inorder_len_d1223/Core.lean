namespace TreeLen.Core
inductive NodeTree (α : Type) where
  | empty : NodeTree α
  | branch : α -> NodeTree α -> NodeTree α -> NodeTree α
def tSize {α : Type} : NodeTree α -> Nat
  | .empty => 0
  | .branch _ l r => 1 + tSize l + tSize r
def inorder {α : Type} : NodeTree α -> List α
  | .empty => []
  | .branch v l r => inorder l ++ [v] ++ inorder r
theorem inorder_length {α : Type} (t : NodeTree α) :
    (inorder t).length = tSize t := by
  induction t with
  | empty => rfl
  | branch v l r ihl ihr =>
      simp [inorder, tSize, ihl, ihr]
      omega
end TreeLen.Core
