namespace TakeDrop.UnitTests
structure SplitPlan where
  kept : Nat
  dropped : Nat
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _ + 1, [] => []
  | k + 1, x :: xs => x :: takeN k xs
def dropN : Nat -> List Nat -> List Nat
  | 0, xs => xs
  | _ + 1, [] => []
  | k + 1, _ :: xs => dropN k xs
theorem take_ground : takeN 2 [1, 2, 3] = [1, 2] := rfl
theorem drop_ground : dropN 2 [1, 2, 3] = [3] := rfl
theorem take_zero : takeN 0 [9, 8] = [] := rfl
end TakeDrop.UnitTests
