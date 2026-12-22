namespace ListAllD72.PropTests
def allB (p : Nat -> Bool) : List Nat -> Bool
  | [] => true
  | x :: xs => p x && allB p xs
theorem append_law (p : Nat -> Bool) (xs ys : List Nat) :
    allB p (xs ++ ys) = (allB p xs && allB p ys) := by
  induction xs with
  | nil => simp [allB]
  | cons x xs ih => simp [allB, ih, Bool.and_assoc]
theorem cons_law (p : Nat -> Bool) (x : Nat) (xs : List Nat) :
    allB p (x :: xs) = (p x && allB p xs) := rfl
end ListAllD72.PropTests
