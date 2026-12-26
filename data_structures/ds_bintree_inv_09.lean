/-! # ds_bintree_inv_09
Binary tree structural induction invariants (mirror, size, height, leaves) #9.
-/
inductive BTree_9 (α : Type) where
  | leaf : BTree_9 α
  | node : BTree_9 α → α → BTree_9 α → BTree_9 α

def btSize_9 {α : Type} : BTree_9 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_9 l + btSize_9 r + 1

def btHeight_9 {α : Type} : BTree_9 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_9 l) (btHeight_9 r) + 1

def btMirror_9 {α : Type} : BTree_9 α → BTree_9 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_9 r) v (btMirror_9 l)

def btInorder_9 {α : Type} : BTree_9 α → List α
  | .leaf => []
  | .node l v r => btInorder_9 l ++ [v] ++ btInorder_9 r

theorem btMirror_invol_9 {α : Type} (t : BTree_9 α) :
    btMirror_9 (btMirror_9 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_9, ihl, ihr]

theorem btSize_mirror_9 {α : Type} (t : BTree_9 α) :
    btSize_9 (btMirror_9 t) = btSize_9 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_9, btSize_9, ihl, ihr]; omega

theorem btHeight_le_size_9 {α : Type} (t : BTree_9 α) :
    btHeight_9 t ≤ btSize_9 t := by
  induction t with
  | leaf => simp [btHeight_9, btSize_9]
  | node l v r ihl ihr => simp [btHeight_9, btSize_9]; omega

theorem btInorder_len_9 {α : Type} (t : BTree_9 α) :
    (btInorder_9 t).length = btSize_9 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_9, btSize_9, List.length_append, ihl, ihr]; omega
