namespace TakeDropD69.Core
structure SplitPlan where
  cut : Nat
  front : Nat
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: takeN n xs
def dropN : Nat -> List Nat -> List Nat
  | 0, xs => xs
  | _, [] => []
  | n + 1, _ :: xs => dropN n xs
theorem takeN_dropN_append (n : Nat) (xs : List Nat) :
    takeN n xs ++ dropN n xs = xs := by
  induction n generalizing xs with
  | zero => simp [takeN, dropN]
  | succ n ih =>
      cases xs with
      | nil => simp [takeN, dropN]
      | cons x xs => simp [takeN, dropN, ih]
theorem takeN_zero (xs : List Nat) : takeN 0 xs = [] := by
  simp [takeN]
theorem dropN_zero (xs : List Nat) : dropN 0 xs = xs := by
  simp [dropN]
end TakeDropD69.Core
