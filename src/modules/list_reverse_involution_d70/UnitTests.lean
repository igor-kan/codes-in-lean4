namespace RevInvD70.UnitTests
def rev : List Nat -> List Nat
  | [] => []
  | x :: xs => rev xs ++ [x]
theorem rev_ground : rev [1, 2, 3] = [3, 2, 1] := rfl
theorem rev_empty : rev ([] : List Nat) = ([] : List Nat) := rfl
theorem rev_single : rev [7] = [7] := rfl
end RevInvD70.UnitTests
