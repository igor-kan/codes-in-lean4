namespace ListAllD72.Decidability
def allB (p : Nat -> Bool) : List Nat -> Bool
  | [] => true
  | x :: xs => p x && allB p xs
def benchList : List Nat := [2, 4, 6, 8]
theorem bench_even : allB (fun x => x % 2 == 0) benchList = true := by decide
theorem bench_split : allB (fun x => x > 0) (benchList ++ [10]) = true := by decide
end ListAllD72.Decidability
