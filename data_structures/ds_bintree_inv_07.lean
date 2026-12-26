/-! # ds_bintree_inv_07
Binary tree structural induction invariants (mirror, size, height, leaves) #7.
-/
inductive BTree_7 (α : Type) where
  | leaf : BTree_7 α
  | node : BTree_7 α → α → BTree_7 α → BTree_7 α

def btSize_7 {α : Type} : BTree_7 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_7 l + btSize_7 r + 1

def btHeight_7 {α : Type} : BTree_7 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_7 l) (btHeight_7 r) + 1

def btMirror_7 {α : Type} : BTree_7 α → BTree_7 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_7 r) v (btMirror_7 l)

def btInorder_7 {α : Type} : BTree_7 α → List α
  | .leaf => []
  | .node l v r => btInorder_7 l ++ [v] ++ btInorder_7 r

theorem btMirror_invol_7 {α : Type} (t : BTree_7 α) :
    btMirror_7 (btMirror_7 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_7, ihl, ihr]

theorem btSize_mirror_7 {α : Type} (t : BTree_7 α) :
    btSize_7 (btMirror_7 t) = btSize_7 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_7, btSize_7, ihl, ihr]; omega

theorem btHeight_le_size_7 {α : Type} (t : BTree_7 α) :
    btHeight_7 t ≤ btSize_7 t := by
  induction t with
  | leaf => simp [btHeight_7, btSize_7]
  | node l v r ihl ihr => simp [btHeight_7, btSize_7]; omega

theorem btInorder_len_7 {α : Type} (t : BTree_7 α) :
    (btInorder_7 t).length = btSize_7 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_7, btSize_7, List.length_append, ihl, ihr]; omega
