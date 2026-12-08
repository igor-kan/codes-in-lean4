namespace TakeDrop.PropTests
structure SplitPlan where
  kept : Nat
  dropped : Nat
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _ + 1, [] => []
  | k + 1, x :: xs => x :: takeN k xs
def dropN : Nat -> List Nat -> List Nat
  | 0, xs => xs
  | _ + 1, [] => []
  | k + 1, _ :: xs => dropN k xs
theorem length_bound (k : Nat) (xs : List Nat) : (takeN k xs).length <= k := by
  induction k generalizing xs with
  | zero => simp [takeN]
  | succ k ih =>
      cases xs with
      | nil => simp [takeN]
      | cons x xs =>
          simp only [takeN, List.length_cons]
          exact Nat.succ_le_succ (ih xs)
theorem recombine_law (k : Nat) (xs : List Nat) :
    takeN k xs ++ dropN k xs = xs := by
  induction k generalizing xs with
  | zero => simp [takeN, dropN]
  | succ k ih =>
      cases xs with
      | nil => simp [takeN, dropN]
      | cons x xs => simp [takeN, dropN, ih xs]
end TakeDrop.PropTests
