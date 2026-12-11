namespace TakeDropD69.UnitTests
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: takeN n xs
def dropN : Nat -> List Nat -> List Nat
  | 0, xs => xs
  | _, [] => []
  | n + 1, _ :: xs => dropN n xs
theorem split_ground : takeN 2 [1, 2, 3] ++ dropN 2 [1, 2, 3] = [1, 2, 3] := rfl
theorem take_ground : takeN 2 [1, 2, 3] = [1, 2] := rfl
theorem drop_ground : dropN 2 [1, 2, 3] = [3] := rfl
end TakeDropD69.UnitTests
