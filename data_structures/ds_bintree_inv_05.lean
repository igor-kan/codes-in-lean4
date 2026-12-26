/-! # ds_bintree_inv_05
Binary tree structural induction invariants (mirror, size, height, leaves) #5.
-/
inductive BTree_5 (α : Type) where
  | leaf : BTree_5 α
  | node : BTree_5 α → α → BTree_5 α → BTree_5 α

def btSize_5 {α : Type} : BTree_5 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_5 l + btSize_5 r + 1

def btHeight_5 {α : Type} : BTree_5 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_5 l) (btHeight_5 r) + 1

def btMirror_5 {α : Type} : BTree_5 α → BTree_5 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_5 r) v (btMirror_5 l)

def btInorder_5 {α : Type} : BTree_5 α → List α
  | .leaf => []
  | .node l v r => btInorder_5 l ++ [v] ++ btInorder_5 r

theorem btMirror_invol_5 {α : Type} (t : BTree_5 α) :
    btMirror_5 (btMirror_5 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_5, ihl, ihr]

theorem btSize_mirror_5 {α : Type} (t : BTree_5 α) :
    btSize_5 (btMirror_5 t) = btSize_5 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_5, btSize_5, ihl, ihr]; omega

theorem btHeight_le_size_5 {α : Type} (t : BTree_5 α) :
    btHeight_5 t ≤ btSize_5 t := by
  induction t with
  | leaf => simp [btHeight_5, btSize_5]
  | node l v r ihl ihr => simp [btHeight_5, btSize_5]; omega

theorem btInorder_len_5 {α : Type} (t : BTree_5 α) :
    (btInorder_5 t).length = btSize_5 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_5, btSize_5, List.length_append, ihl, ihr]; omega
