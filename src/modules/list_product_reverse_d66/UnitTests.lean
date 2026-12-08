namespace ProdRev.UnitTests
structure ProdPlan where
  len : Nat
  value : Nat
def prodList : List Nat -> Nat
  | [] => 1
  | x :: xs => x * prodList xs
theorem prod_ground : prodList [2, 3, 4] = 24 := rfl
theorem prod_empty : prodList ([] : List Nat) = 1 := rfl
theorem prod_single : prodList [5] = 5 := rfl
end ProdRev.UnitTests
