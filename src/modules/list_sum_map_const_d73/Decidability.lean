namespace SumMapD73.Decidability
def total : List Nat -> Nat
  | [] => 0
  | x :: xs => x + total xs
def benchList : List Nat := [2, 4, 6]
theorem bench_const : total (benchList.map (fun _ => 7)) = 21 := by decide
theorem bench_append : total (benchList ++ [8]) = 20 := by decide
end SumMapD73.Decidability
