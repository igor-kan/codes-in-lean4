/-! # ds_bintree_inv_02
Binary tree structural induction invariants (mirror, size, height, leaves) #2.
-/
inductive BTree_2 (α : Type) where
  | leaf : BTree_2 α
  | node : BTree_2 α → α → BTree_2 α → BTree_2 α

def btSize_2 {α : Type} : BTree_2 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_2 l + btSize_2 r + 1

def btHeight_2 {α : Type} : BTree_2 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_2 l) (btHeight_2 r) + 1

def btMirror_2 {α : Type} : BTree_2 α → BTree_2 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_2 r) v (btMirror_2 l)

def btInorder_2 {α : Type} : BTree_2 α → List α
  | .leaf => []
  | .node l v r => btInorder_2 l ++ [v] ++ btInorder_2 r

theorem btMirror_invol_2 {α : Type} (t : BTree_2 α) :
    btMirror_2 (btMirror_2 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_2, ihl, ihr]

theorem btSize_mirror_2 {α : Type} (t : BTree_2 α) :
    btSize_2 (btMirror_2 t) = btSize_2 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_2, btSize_2, ihl, ihr]; omega

theorem btHeight_le_size_2 {α : Type} (t : BTree_2 α) :
    btHeight_2 t ≤ btSize_2 t := by
  induction t with
  | leaf => simp [btHeight_2, btSize_2]
  | node l v r ihl ihr => simp [btHeight_2, btSize_2]; omega

theorem btInorder_len_2 {α : Type} (t : BTree_2 α) :
    (btInorder_2 t).length = btSize_2 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_2, btSize_2, List.length_append, ihl, ihr]; omega
