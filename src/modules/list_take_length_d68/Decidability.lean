namespace TakeLenD68.Decidability
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: takeN n xs
def benchInput : List Nat := [1, 2, 3, 4, 5]
theorem bench_len : (takeN 3 benchInput).length = 3 := rfl
theorem bench_values : takeN 3 benchInput = [1, 2, 3] := rfl
end TakeLenD68.Decidability
