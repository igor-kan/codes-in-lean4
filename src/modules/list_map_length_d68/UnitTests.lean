namespace MapLenD68.UnitTests
def inc (x : Nat) : Nat := x + 1
theorem map_ground : ([1, 2, 3] : List Nat).map inc = [2, 3, 4] := rfl
theorem map_len_ground : (([1, 2, 3] : List Nat).map inc).length = 3 := rfl
theorem map_empty_ground : ([] : List Nat).map inc = [] := rfl
end MapLenD68.UnitTests
