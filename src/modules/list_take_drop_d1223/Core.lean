namespace TakeDrop.Core
def myTake {α : Type} : Nat -> List α -> List α
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: myTake n xs
def myDrop {α : Type} : Nat -> List α -> List α
  | 0, xs => xs
  | _, [] => []
  | n + 1, _ :: xs => myDrop n xs
theorem myTake_append_myDrop {α : Type} (n : Nat) (xs : List α) :
    myTake n xs ++ myDrop n xs = xs := by
  induction n generalizing xs with
  | zero => cases xs <;> rfl
  | succ k ih =>
      cases xs with
      | nil => rfl
      | cons x tl => simp [myTake, myDrop, ih]
end TakeDrop.Core
