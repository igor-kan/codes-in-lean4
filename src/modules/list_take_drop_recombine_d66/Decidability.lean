namespace TakeDrop.Decidability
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
def benchInput : List Nat := [10, 20, 30, 40]
theorem bench_take : takeN 3 benchInput = [10, 20, 30] := rfl
theorem bench_drop : dropN 3 benchInput = [40] := rfl
end TakeDrop.Decidability
