namespace SumAppendD68.UnitTests
def sumL : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumL xs
theorem sum_ground : sumL [1, 2, 3] = 6 := rfl
theorem sum_empty : sumL ([] : List Nat) = 0 := rfl
theorem sum_single : sumL [7] = 7 := rfl
end SumAppendD68.UnitTests
