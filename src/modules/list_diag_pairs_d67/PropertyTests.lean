namespace DiagPairsD67.PropTests
structure PairPlan where
  len : Nat
  pairs : Nat
def diag : List Nat -> List (Nat × Nat)
  | [] => []
  | x :: xs => (x, x) :: diag xs
theorem length_law (xs : List Nat) : (diag xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [diag, ih]
theorem fst_law (xs : List Nat) : (diag xs).map Prod.fst = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [diag, ih]
end DiagPairsD67.PropTests
