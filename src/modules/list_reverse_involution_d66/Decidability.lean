namespace RevInv.Decidability
structure RevPlan where
  len : Nat
  steps : Nat
def myReverse : List Nat -> List Nat
  | [] => []
  | x :: xs => myReverse xs ++ [x]
def benchInput : List Nat := [4, 5, 6]
theorem bench_rev : myReverse benchInput = [6, 5, 4] := rfl
theorem bench_len : (myReverse benchInput).length = 3 := rfl
end RevInv.Decidability
