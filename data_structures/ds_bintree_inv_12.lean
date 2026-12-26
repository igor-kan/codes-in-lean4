/-! # ds_bintree_inv_12
Binary tree structural induction invariants (mirror, size, height, leaves) #12.
-/
inductive BTree_12 (α : Type) where
  | leaf : BTree_12 α
  | node : BTree_12 α → α → BTree_12 α → BTree_12 α

def btSize_12 {α : Type} : BTree_12 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_12 l + btSize_12 r + 1

def btHeight_12 {α : Type} : BTree_12 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_12 l) (btHeight_12 r) + 1

def btMirror_12 {α : Type} : BTree_12 α → BTree_12 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_12 r) v (btMirror_12 l)

def btInorder_12 {α : Type} : BTree_12 α → List α
  | .leaf => []
  | .node l v r => btInorder_12 l ++ [v] ++ btInorder_12 r

theorem btMirror_invol_12 {α : Type} (t : BTree_12 α) :
    btMirror_12 (btMirror_12 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_12, ihl, ihr]

theorem btSize_mirror_12 {α : Type} (t : BTree_12 α) :
    btSize_12 (btMirror_12 t) = btSize_12 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_12, btSize_12, ihl, ihr]; omega

theorem btHeight_le_size_12 {α : Type} (t : BTree_12 α) :
    btHeight_12 t ≤ btSize_12 t := by
  induction t with
  | leaf => simp [btHeight_12, btSize_12]
  | node l v r ihl ihr => simp [btHeight_12, btSize_12]; omega

theorem btInorder_len_12 {α : Type} (t : BTree_12 α) :
    (btInorder_12 t).length = btSize_12 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_12, btSize_12, List.length_append, ihl, ihr]; omega
