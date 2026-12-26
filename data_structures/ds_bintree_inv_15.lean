/-! # ds_bintree_inv_15
Binary tree structural induction invariants (mirror, size, height, leaves) #15.
-/
inductive BTree_15 (α : Type) where
  | leaf : BTree_15 α
  | node : BTree_15 α → α → BTree_15 α → BTree_15 α

def btSize_15 {α : Type} : BTree_15 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_15 l + btSize_15 r + 1

def btHeight_15 {α : Type} : BTree_15 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_15 l) (btHeight_15 r) + 1

def btMirror_15 {α : Type} : BTree_15 α → BTree_15 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_15 r) v (btMirror_15 l)

def btInorder_15 {α : Type} : BTree_15 α → List α
  | .leaf => []
  | .node l v r => btInorder_15 l ++ [v] ++ btInorder_15 r

theorem btMirror_invol_15 {α : Type} (t : BTree_15 α) :
    btMirror_15 (btMirror_15 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_15, ihl, ihr]

theorem btSize_mirror_15 {α : Type} (t : BTree_15 α) :
    btSize_15 (btMirror_15 t) = btSize_15 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_15, btSize_15, ihl, ihr]; omega

theorem btHeight_le_size_15 {α : Type} (t : BTree_15 α) :
    btHeight_15 t ≤ btSize_15 t := by
  induction t with
  | leaf => simp [btHeight_15, btSize_15]
  | node l v r ihl ihr => simp [btHeight_15, btSize_15]; omega

theorem btInorder_len_15 {α : Type} (t : BTree_15 α) :
    (btInorder_15 t).length = btSize_15 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_15, btSize_15, List.length_append, ihl, ihr]; omega
