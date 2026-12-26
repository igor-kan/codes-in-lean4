/-! # ds_bintree_inv_08
Binary tree structural induction invariants (mirror, size, height, leaves) #8.
-/
inductive BTree_8 (α : Type) where
  | leaf : BTree_8 α
  | node : BTree_8 α → α → BTree_8 α → BTree_8 α

def btSize_8 {α : Type} : BTree_8 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_8 l + btSize_8 r + 1

def btHeight_8 {α : Type} : BTree_8 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_8 l) (btHeight_8 r) + 1

def btMirror_8 {α : Type} : BTree_8 α → BTree_8 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_8 r) v (btMirror_8 l)

def btInorder_8 {α : Type} : BTree_8 α → List α
  | .leaf => []
  | .node l v r => btInorder_8 l ++ [v] ++ btInorder_8 r

theorem btMirror_invol_8 {α : Type} (t : BTree_8 α) :
    btMirror_8 (btMirror_8 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_8, ihl, ihr]

theorem btSize_mirror_8 {α : Type} (t : BTree_8 α) :
    btSize_8 (btMirror_8 t) = btSize_8 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_8, btSize_8, ihl, ihr]; omega

theorem btHeight_le_size_8 {α : Type} (t : BTree_8 α) :
    btHeight_8 t ≤ btSize_8 t := by
  induction t with
  | leaf => simp [btHeight_8, btSize_8]
  | node l v r ihl ihr => simp [btHeight_8, btSize_8]; omega

theorem btInorder_len_8 {α : Type} (t : BTree_8 α) :
    (btInorder_8 t).length = btSize_8 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_8, btSize_8, List.length_append, ihl, ihr]; omega
