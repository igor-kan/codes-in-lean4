namespace RepListD73.UnitTests
def buildList (v : Nat) : Nat -> List Nat
  | 0 => []
  | n + 1 => v :: buildList v n
theorem ground_three : buildList 7 3 = [7, 7, 7] := rfl
theorem ground_len : (buildList 7 4).length = 4 := rfl
theorem ground_empty : buildList 9 0 = [] := rfl
end RepListD73.UnitTests
