/-! # ds_bintree_inv_14
Binary tree structural induction invariants (mirror, size, height, leaves) #14.
-/
inductive BTree_14 (α : Type) where
  | leaf : BTree_14 α
  | node : BTree_14 α → α → BTree_14 α → BTree_14 α

def btSize_14 {α : Type} : BTree_14 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_14 l + btSize_14 r + 1

def btHeight_14 {α : Type} : BTree_14 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_14 l) (btHeight_14 r) + 1

def btMirror_14 {α : Type} : BTree_14 α → BTree_14 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_14 r) v (btMirror_14 l)

def btInorder_14 {α : Type} : BTree_14 α → List α
  | .leaf => []
  | .node l v r => btInorder_14 l ++ [v] ++ btInorder_14 r

theorem btMirror_invol_14 {α : Type} (t : BTree_14 α) :
    btMirror_14 (btMirror_14 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_14, ihl, ihr]

theorem btSize_mirror_14 {α : Type} (t : BTree_14 α) :
    btSize_14 (btMirror_14 t) = btSize_14 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_14, btSize_14, ihl, ihr]; omega

theorem btHeight_le_size_14 {α : Type} (t : BTree_14 α) :
    btHeight_14 t ≤ btSize_14 t := by
  induction t with
  | leaf => simp [btHeight_14, btSize_14]
  | node l v r ihl ihr => simp [btHeight_14, btSize_14]; omega

theorem btInorder_len_14 {α : Type} (t : BTree_14 α) :
    (btInorder_14 t).length = btSize_14 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_14, btSize_14, List.length_append, ihl, ihr]; omega
