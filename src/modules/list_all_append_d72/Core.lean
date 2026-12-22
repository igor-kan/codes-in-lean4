namespace ListAllD72.Core
def allB (p : Nat -> Bool) : List Nat -> Bool
  | [] => true
  | x :: xs => p x && allB p xs
theorem allB_cons (p : Nat -> Bool) (x : Nat) (xs : List Nat) :
    allB p (x :: xs) = (p x && allB p xs) := rfl
theorem allB_append (p : Nat -> Bool) (xs ys : List Nat) :
    allB p (xs ++ ys) = (allB p xs && allB p ys) := by
  induction xs with
  | nil => simp [allB]
  | cons x xs ih => simp [allB, ih, Bool.and_assoc]
end ListAllD72.Core
