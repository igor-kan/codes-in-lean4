namespace CtPred.Decidability
structure CountPlan where
  hits : Nat
  total : Nat
def count (p : Nat -> Bool) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + count p xs
def benchInput : List Nat := [2, 4, 6, 7, 9]
theorem bench_count : count (fun n => decide (n % 2 = 0)) benchInput = 3 := rfl
theorem bench_total : benchInput.length = 5 := rfl
end CtPred.Decidability
