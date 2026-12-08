namespace RevInv.PropTests
structure RevPlan where
  len : Nat
  steps : Nat
def myReverse : List Nat -> List Nat
  | [] => []
  | x :: xs => myReverse xs ++ [x]
theorem length_law (xs : List Nat) : (myReverse xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [myReverse, ih]
theorem append_law (xs ys : List Nat) :
    myReverse (xs ++ ys) = myReverse ys ++ myReverse xs := by
  induction xs with
  | nil => simp [myReverse]
  | cons x rest ih => simp [myReverse, ih, List.append_assoc]
theorem involution_law (xs : List Nat) : myReverse (myReverse xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [myReverse, append_law, ih]
end RevInv.PropTests
