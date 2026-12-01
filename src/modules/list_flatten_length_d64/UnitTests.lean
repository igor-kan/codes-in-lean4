namespace FlAtN.UnitTests
structure FlattenPlan where
  outer : Nat
  inner : Nat
def flatten : List (List Nat) -> List Nat
  | [] => []
  | xs :: xss => xs ++ flatten xss
theorem flatten_ground : flatten [[1, 2], [3], [4, 5, 6]] = [1, 2, 3, 4, 5, 6] := rfl
theorem flatten_empty : flatten ([] : List (List Nat)) = [] := rfl
theorem flatten_length_ground : (flatten [[1], [2, 3]]).length = 3 := rfl
end FlAtN.UnitTests
