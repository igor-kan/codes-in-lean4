namespace ProdRev.Decidability
structure ProdPlan where
  len : Nat
  value : Nat
def prodList : List Nat -> Nat
  | [] => 1
  | x :: xs => x * prodList xs
def benchInput : List Nat := [1, 2, 3, 4]
theorem bench_prod : prodList benchInput = 24 := rfl
theorem bench_rev : prodList benchInput.reverse = 24 := rfl
end ProdRev.Decidability
