namespace TreeBoundD72.PropTests
inductive NatTree where
  | leaf : NatTree
  | node (l r : NatTree) : NatTree
def treeSize : NatTree -> Nat
  | .leaf => 1
  | .node l r => 1 + treeSize l + treeSize r
def treeDepth : NatTree -> Nat
  | .leaf => 0
  | .node l r => 1 + Nat.max (treeDepth l) (treeDepth r)
theorem depth_bound (t : NatTree) : treeDepth t <= treeSize t := by
  induction t with
  | leaf => simp [treeDepth, treeSize]
  | node l r ihl ihr =>
      have hl : treeDepth l <= treeSize l + treeSize r := by omega
      have hr : treeDepth r <= treeSize l + treeSize r := by omega
      have hmax : Nat.max (treeDepth l) (treeDepth r) <= treeSize l + treeSize r := by
        apply Nat.max_le.mpr
        exact ⟨hl, hr⟩
      simp [treeDepth, treeSize]
      omega
theorem size_pos (t : NatTree) : 0 < treeSize t := by
  induction t with
  | leaf => simp [treeSize]
  | node l r ihl ihr => simp [treeSize]; omega
end TreeBoundD72.PropTests
