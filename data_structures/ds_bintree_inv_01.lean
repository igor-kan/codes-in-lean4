/-! # ds_bintree_inv_01
Binary tree structural induction invariants (mirror, size, height, leaves) #1.
-/
inductive BTree_1 (α : Type) where
  | leaf : BTree_1 α
  | node : BTree_1 α → α → BTree_1 α → BTree_1 α

def btSize_1 {α : Type} : BTree_1 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_1 l + btSize_1 r + 1

def btHeight_1 {α : Type} : BTree_1 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_1 l) (btHeight_1 r) + 1

def btMirror_1 {α : Type} : BTree_1 α → BTree_1 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_1 r) v (btMirror_1 l)

def btInorder_1 {α : Type} : BTree_1 α → List α
  | .leaf => []
  | .node l v r => btInorder_1 l ++ [v] ++ btInorder_1 r

theorem btMirror_invol_1 {α : Type} (t : BTree_1 α) :
    btMirror_1 (btMirror_1 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_1, ihl, ihr]

theorem btSize_mirror_1 {α : Type} (t : BTree_1 α) :
    btSize_1 (btMirror_1 t) = btSize_1 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_1, btSize_1, ihl, ihr]; omega

theorem btHeight_le_size_1 {α : Type} (t : BTree_1 α) :
    btHeight_1 t ≤ btSize_1 t := by
  induction t with
  | leaf => simp [btHeight_1, btSize_1]
  | node l v r ihl ihr => simp [btHeight_1, btSize_1]; omega

theorem btInorder_len_1 {α : Type} (t : BTree_1 α) :
    (btInorder_1 t).length = btSize_1 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_1, btSize_1, List.length_append, ihl, ihr]; omega
