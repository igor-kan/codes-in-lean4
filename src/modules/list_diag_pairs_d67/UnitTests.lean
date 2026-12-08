namespace DiagPairsD67.UnitTests
structure PairPlan where
  len : Nat
  pairs : Nat
def diag : List Nat -> List (Nat × Nat)
  | [] => []
  | x :: xs => (x, x) :: diag xs
theorem diag_ground : diag [1, 2, 3] = [(1, 1), (2, 2), (3, 3)] := rfl
theorem diag_length_ground : (diag [4, 5]).length = 2 := rfl
theorem diag_empty : diag ([] : List Nat) = [] := rfl
end DiagPairsD67.UnitTests
