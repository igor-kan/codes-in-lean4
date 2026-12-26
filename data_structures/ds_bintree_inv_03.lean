/-! # ds_bintree_inv_03
Binary tree structural induction invariants (mirror, size, height, leaves) #3.
-/
inductive BTree_3 (α : Type) where
  | leaf : BTree_3 α
  | node : BTree_3 α → α → BTree_3 α → BTree_3 α

def btSize_3 {α : Type} : BTree_3 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_3 l + btSize_3 r + 1

def btHeight_3 {α : Type} : BTree_3 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_3 l) (btHeight_3 r) + 1

def btMirror_3 {α : Type} : BTree_3 α → BTree_3 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_3 r) v (btMirror_3 l)

def btInorder_3 {α : Type} : BTree_3 α → List α
  | .leaf => []
  | .node l v r => btInorder_3 l ++ [v] ++ btInorder_3 r

theorem btMirror_invol_3 {α : Type} (t : BTree_3 α) :
    btMirror_3 (btMirror_3 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_3, ihl, ihr]

theorem btSize_mirror_3 {α : Type} (t : BTree_3 α) :
    btSize_3 (btMirror_3 t) = btSize_3 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_3, btSize_3, ihl, ihr]; omega

theorem btHeight_le_size_3 {α : Type} (t : BTree_3 α) :
    btHeight_3 t ≤ btSize_3 t := by
  induction t with
  | leaf => simp [btHeight_3, btSize_3]
  | node l v r ihl ihr => simp [btHeight_3, btSize_3]; omega

theorem btInorder_len_3 {α : Type} (t : BTree_3 α) :
    (btInorder_3 t).length = btSize_3 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_3, btSize_3, List.length_append, ihl, ihr]; omega
