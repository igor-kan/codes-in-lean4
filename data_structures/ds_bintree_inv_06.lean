/-! # ds_bintree_inv_06
Binary tree structural induction invariants (mirror, size, height, leaves) #6.
-/
inductive BTree_6 (α : Type) where
  | leaf : BTree_6 α
  | node : BTree_6 α → α → BTree_6 α → BTree_6 α

def btSize_6 {α : Type} : BTree_6 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_6 l + btSize_6 r + 1

def btHeight_6 {α : Type} : BTree_6 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_6 l) (btHeight_6 r) + 1

def btMirror_6 {α : Type} : BTree_6 α → BTree_6 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_6 r) v (btMirror_6 l)

def btInorder_6 {α : Type} : BTree_6 α → List α
  | .leaf => []
  | .node l v r => btInorder_6 l ++ [v] ++ btInorder_6 r

theorem btMirror_invol_6 {α : Type} (t : BTree_6 α) :
    btMirror_6 (btMirror_6 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_6, ihl, ihr]

theorem btSize_mirror_6 {α : Type} (t : BTree_6 α) :
    btSize_6 (btMirror_6 t) = btSize_6 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_6, btSize_6, ihl, ihr]; omega

theorem btHeight_le_size_6 {α : Type} (t : BTree_6 α) :
    btHeight_6 t ≤ btSize_6 t := by
  induction t with
  | leaf => simp [btHeight_6, btSize_6]
  | node l v r ihl ihr => simp [btHeight_6, btSize_6]; omega

theorem btInorder_len_6 {α : Type} (t : BTree_6 α) :
    (btInorder_6 t).length = btSize_6 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_6, btSize_6, List.length_append, ihl, ihr]; omega
