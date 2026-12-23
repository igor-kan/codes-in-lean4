namespace RevAppD73.Decidability
def revN : List Nat -> List Nat
  | [] => []
  | x :: xs => revN xs ++ [x]
def benchList : List Nat := [4, 5, 6]
theorem bench_append :
    revN (benchList ++ [7]) = revN [7] ++ revN benchList := by decide
theorem bench_len : (revN benchList).length = 3 := by decide
end RevAppD73.Decidability
