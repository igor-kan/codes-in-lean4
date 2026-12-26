/-! # ds_bintree_inv_11
Binary tree structural induction invariants (mirror, size, height, leaves) #11.
-/
inductive BTree_11 (α : Type) where
  | leaf : BTree_11 α
  | node : BTree_11 α → α → BTree_11 α → BTree_11 α

def btSize_11 {α : Type} : BTree_11 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_11 l + btSize_11 r + 1

def btHeight_11 {α : Type} : BTree_11 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_11 l) (btHeight_11 r) + 1

def btMirror_11 {α : Type} : BTree_11 α → BTree_11 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_11 r) v (btMirror_11 l)

def btInorder_11 {α : Type} : BTree_11 α → List α
  | .leaf => []
  | .node l v r => btInorder_11 l ++ [v] ++ btInorder_11 r

theorem btMirror_invol_11 {α : Type} (t : BTree_11 α) :
    btMirror_11 (btMirror_11 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_11, ihl, ihr]

theorem btSize_mirror_11 {α : Type} (t : BTree_11 α) :
    btSize_11 (btMirror_11 t) = btSize_11 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_11, btSize_11, ihl, ihr]; omega

theorem btHeight_le_size_11 {α : Type} (t : BTree_11 α) :
    btHeight_11 t ≤ btSize_11 t := by
  induction t with
  | leaf => simp [btHeight_11, btSize_11]
  | node l v r ihl ihr => simp [btHeight_11, btSize_11]; omega

theorem btInorder_len_11 {α : Type} (t : BTree_11 α) :
    (btInorder_11 t).length = btSize_11 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_11, btSize_11, List.length_append, ihl, ihr]; omega
