namespace TakeDropD69.PropTests
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: takeN n xs
def dropN : Nat -> List Nat -> List Nat
  | 0, xs => xs
  | _, [] => []
  | n + 1, _ :: xs => dropN n xs
theorem reconstruct_law (n : Nat) (xs : List Nat) :
    takeN n xs ++ dropN n xs = xs := by
  induction n generalizing xs with
  | zero => simp [takeN, dropN]
  | succ n ih =>
      cases xs with
      | nil => simp [takeN, dropN]
      | cons x xs => simp [takeN, dropN, ih]
theorem zero_cut_law (xs : List Nat) : takeN 0 xs = [] := by
  simp [takeN]
end TakeDropD69.PropTests
