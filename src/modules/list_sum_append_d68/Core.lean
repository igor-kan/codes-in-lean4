namespace SumAppendD68.Core
structure SumPlan where
  values : Nat
  total : Nat
def sumL : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumL xs
theorem sumL_append (xs ys : List Nat) :
    sumL (xs ++ ys) = sumL xs + sumL ys := by
  induction xs with
  | nil => simp [sumL]
  | cons x xs ih => simp [sumL, ih]; omega
theorem sumL_cons (x : Nat) (xs : List Nat) : sumL (x :: xs) = x + sumL xs := rfl
theorem sumL_nil : sumL [] = 0 := rfl
end SumAppendD68.Core
