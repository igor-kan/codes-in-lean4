/-! # ds_bintree_inv_04
Binary tree structural induction invariants (mirror, size, height, leaves) #4.
-/
inductive BTree_4 (α : Type) where
  | leaf : BTree_4 α
  | node : BTree_4 α → α → BTree_4 α → BTree_4 α

def btSize_4 {α : Type} : BTree_4 α → Nat
  | .leaf => 0
  | .node l _ r => btSize_4 l + btSize_4 r + 1

def btHeight_4 {α : Type} : BTree_4 α → Nat
  | .leaf => 0
  | .node l _ r => max (btHeight_4 l) (btHeight_4 r) + 1

def btMirror_4 {α : Type} : BTree_4 α → BTree_4 α
  | .leaf => .leaf
  | .node l v r => .node (btMirror_4 r) v (btMirror_4 l)

def btInorder_4 {α : Type} : BTree_4 α → List α
  | .leaf => []
  | .node l v r => btInorder_4 l ++ [v] ++ btInorder_4 r

theorem btMirror_invol_4 {α : Type} (t : BTree_4 α) :
    btMirror_4 (btMirror_4 t) = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_4, ihl, ihr]

theorem btSize_mirror_4 {α : Type} (t : BTree_4 α) :
    btSize_4 (btMirror_4 t) = btSize_4 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btMirror_4, btSize_4, ihl, ihr]; omega

theorem btHeight_le_size_4 {α : Type} (t : BTree_4 α) :
    btHeight_4 t ≤ btSize_4 t := by
  induction t with
  | leaf => simp [btHeight_4, btSize_4]
  | node l v r ihl ihr => simp [btHeight_4, btSize_4]; omega

theorem btInorder_len_4 {α : Type} (t : BTree_4 α) :
    (btInorder_4 t).length = btSize_4 t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr => simp [btInorder_4, btSize_4, List.length_append, ihl, ihr]; omega
