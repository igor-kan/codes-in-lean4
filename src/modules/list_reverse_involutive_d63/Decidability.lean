namespace RevInv.Decidability
structure RevPlan where
  length : Nat
  pivot : Nat
def revN : List Nat -> List Nat
  | [] => []
  | x :: xs => revN xs ++ [x]
def benchInput : List Nat := [1, 2, 3, 4, 5, 6]
theorem bench_reverse : revN benchInput = [6, 5, 4, 3, 2, 1] := rfl
theorem bench_length : (revN benchInput).length = 6 := rfl
end RevInv.Decidability
