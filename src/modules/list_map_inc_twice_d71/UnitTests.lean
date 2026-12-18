namespace ListIncD71.UnitTests
def incAll : List Nat -> List Nat
  | [] => []
  | x :: xs => (x + 1) :: incAll xs
theorem inc_ground : incAll [1, 2, 3] = [2, 3, 4] := rfl
theorem inc_empty : incAll ([] : List Nat) = ([] : List Nat) := rfl
theorem inc_len_ground : (incAll [4, 5]).length = 2 := rfl
end ListIncD71.UnitTests
