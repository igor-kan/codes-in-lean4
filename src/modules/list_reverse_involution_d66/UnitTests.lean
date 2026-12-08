namespace RevInv.UnitTests
structure RevPlan where
  len : Nat
  steps : Nat
def myReverse : List Nat -> List Nat
  | [] => []
  | x :: xs => myReverse xs ++ [x]
theorem rev_ground : myReverse [1, 2, 3] = [3, 2, 1] := rfl
theorem rev_empty : myReverse ([] : List Nat) = [] := rfl
theorem rev_single : myReverse [7] = [7] := rfl
end RevInv.UnitTests
