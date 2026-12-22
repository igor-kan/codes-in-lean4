namespace TreeBoundD72.UnitTests
inductive NatTree where
  | leaf : NatTree
  | node (l r : NatTree) : NatTree
def treeSize : NatTree -> Nat
  | .leaf => 1
  | .node l r => 1 + treeSize l + treeSize r
def treeDepth : NatTree -> Nat
  | .leaf => 0
  | .node l r => 1 + Nat.max (treeDepth l) (treeDepth r)
def sample : NatTree := .node .leaf (.node .leaf .leaf)
theorem sample_size : treeSize sample = 5 := rfl
theorem sample_depth : treeDepth sample = 2 := rfl
theorem leaf_size : treeSize .leaf = 1 := rfl
end TreeBoundD72.UnitTests
