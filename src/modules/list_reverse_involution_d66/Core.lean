namespace RevInv.Core
structure RevPlan where
  len : Nat
  steps : Nat
def myReverse : List Nat -> List Nat
  | [] => []
  | x :: xs => myReverse xs ++ [x]
theorem myReverse_length (xs : List Nat) : (myReverse xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [myReverse, ih]
theorem myReverse_append (xs ys : List Nat) :
    myReverse (xs ++ ys) = myReverse ys ++ myReverse xs := by
  induction xs with
  | nil => simp [myReverse]
  | cons x rest ih => simp [myReverse, ih, List.append_assoc]
theorem myReverse_involution (xs : List Nat) : myReverse (myReverse xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [myReverse, myReverse_append, ih]
end RevInv.Core
