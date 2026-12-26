/-! # ds_bintree_inv_13
Binary tree structural induction invariants (mirror, size, height, leaves) #13.
-/
inductive BTree_13 (α : Type) where
  | leaf : BTree_13 α
  | node : BTree_13 α → α → BTree_13 α → BTree_13 α

def btSize_13 {α : Type} : BTree_13 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_13 l + btSize_13 r + 1

def btHeight_13 {α : Type} : BTree_13 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_13 l) (btHeight_13 r) + 1

def btMirror_13 {α : Type} : BTree_13 α → BTree_13 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_13 r) v (btMirror_13 l)

def btInorder_13 {α : Type} : BTree_13 α → List α
  | .leaf => []
  | .node l v r => btInorder_13 l ++ [v] ++ btInorder_13 r

theorem btMirror_invol_13 {α : Type} (t : BTree_13 α) :
    btMirror_13 (btMirror_13 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_13, ihl, ihr]

theorem btSize_mirror_13 {α : Type} (t : BTree_13 α) :
    btSize_13 (btMirror_13 t) = btSize_13 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_13, btSize_13, ihl, ihr]; omega

theorem btHeight_le_size_13 {α : Type} (t : BTree_13 α) :
    btHeight_13 t ≤ btSize_13 t := by
  induction t with
  | leaf => simp [btHeight_13, btSize_13]
  | node l v r ihl ihr => simp [btHeight_13, btSize_13]; omega

theorem btInorder_len_13 {α : Type} (t : BTree_13 α) :
    (btInorder_13 t).length = btSize_13 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_13, btSize_13, List.length_append, ihl, ihr]; omega
