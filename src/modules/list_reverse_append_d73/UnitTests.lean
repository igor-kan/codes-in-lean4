namespace RevAppD73.UnitTests
def revN : List Nat -> List Nat
  | [] => []
  | x :: xs => revN xs ++ [x]
theorem ground_three : revN [1, 2, 3] = [3, 2, 1] := rfl
theorem ground_split : revN ([1, 2] ++ [3, 4]) = revN [3, 4] ++ revN [1, 2] := rfl
theorem ground_empty : revN ([] : List Nat) = [] := rfl
end RevAppD73.UnitTests
