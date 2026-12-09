namespace SumAppendD68.PropTests
def sumL : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumL xs
theorem append_law (xs ys : List Nat) :
    sumL (xs ++ ys) = sumL xs + sumL ys := by
  induction xs with
  | nil => simp [sumL]
  | cons x xs ih => simp [sumL, ih]; omega
theorem append_nil_law (xs : List Nat) : sumL (xs ++ []) = sumL xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumL, ih]
end SumAppendD68.PropTests
