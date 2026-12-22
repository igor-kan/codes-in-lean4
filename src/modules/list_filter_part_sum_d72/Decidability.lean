namespace FiltSumD72.Decidability
def sumNat : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumNat xs
def benchInput : List Nat := [5, 10, 15, 20]
theorem bench_div5 : sumNat (benchInput.filter (fun x => x % 5 == 0)) = 50 := by decide
theorem bench_len : (benchInput.filter (fun x => x > 10)).length = 2 := by decide
end FiltSumD72.Decidability
