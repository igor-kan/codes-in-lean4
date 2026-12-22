namespace TreeBoundD72.Decidability
inductive NatTree where
  | leaf : NatTree
  | node (l r : NatTree) : NatTree
def treeSize : NatTree -> Nat
  | .leaf => 1
  | .node l r => 1 + treeSize l + treeSize r
def treeDepth : NatTree -> Nat
  | .leaf => 0
  | .node l r => 1 + Nat.max (treeDepth l) (treeDepth r)
def benchTree : NatTree := .node (.node .leaf .leaf) .leaf
theorem bench_size : treeSize benchTree = 5 := rfl
theorem bench_depth : treeDepth benchTree = 2 := rfl
theorem bench_bound : treeDepth benchTree <= treeSize benchTree := by decide
end TreeBoundD72.Decidability
