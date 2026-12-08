namespace DiagPairsD67.Decidability
structure PairPlan where
  len : Nat
  pairs : Nat
def diag : List Nat -> List (Nat × Nat)
  | [] => []
  | x :: xs => (x, x) :: diag xs
def benchInput : List Nat := [6, 7, 8]
theorem bench_len : (diag benchInput).length = 3 := rfl
theorem bench_fst : (diag benchInput).map Prod.fst = [6, 7, 8] := rfl
end DiagPairsD67.Decidability
