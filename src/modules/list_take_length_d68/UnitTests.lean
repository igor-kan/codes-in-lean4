namespace TakeLenD68.UnitTests
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: takeN n xs
theorem take_ground : takeN 2 [1, 2, 3, 4] = [1, 2] := rfl
theorem take_len_ground : (takeN 2 [1, 2, 3, 4]).length = 2 := rfl
theorem take_zero_ground : takeN 0 [1, 2] = [] := rfl
end TakeLenD68.UnitTests
