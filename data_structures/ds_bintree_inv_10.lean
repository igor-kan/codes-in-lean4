/-! # ds_bintree_inv_10
Binary tree structural induction invariants (mirror, size, height, leaves) #10.
-/
inductive BTree_10 (α : Type) where
  | leaf : BTree_10 α
  | node : BTree_10 α → α → BTree_10 α → BTree_10 α

def btSize_10 {α : Type} : BTree_10 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_10 l + btSize_10 r + 1

def btHeight_10 {α : Type} : BTree_10 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_10 l) (btHeight_10 r) + 1

def btMirror_10 {α : Type} : BTree_10 α → BTree_10 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_10 r) v (btMirror_10 l)

def btInorder_10 {α : Type} : BTree_10 α → List α
  | .leaf => []
  | .node l v r => btInorder_10 l ++ [v] ++ btInorder_10 r

theorem btMirror_invol_10 {α : Type} (t : BTree_10 α) :
    btMirror_10 (btMirror_10 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_10, ihl, ihr]

theorem btSize_mirror_10 {α : Type} (t : BTree_10 α) :
    btSize_10 (btMirror_10 t) = btSize_10 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_10, btSize_10, ihl, ihr]; omega

theorem btHeight_le_size_10 {α : Type} (t : BTree_10 α) :
    btHeight_10 t ≤ btSize_10 t := by
  induction t with
  | leaf => simp [btHeight_10, btSize_10]
  | node l v r ihl ihr => simp [btHeight_10, btSize_10]; omega

theorem btInorder_len_10 {α : Type} (t : BTree_10 α) :
    (btInorder_10 t).length = btSize_10 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_10, btSize_10, List.length_append, ihl, ihr]; omega
