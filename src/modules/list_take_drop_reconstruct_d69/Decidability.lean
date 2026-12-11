namespace TakeDropD69.Decidability
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: takeN n xs
def dropN : Nat -> List Nat -> List Nat
  | 0, xs => xs
  | _, [] => []
  | n + 1, _ :: xs => dropN n xs
def benchInput : List Nat := [4, 5, 6, 7, 8]
theorem bench_take : takeN 3 benchInput = [4, 5, 6] := rfl
theorem bench_drop : dropN 3 benchInput = [7, 8] := rfl
end TakeDropD69.Decidability
