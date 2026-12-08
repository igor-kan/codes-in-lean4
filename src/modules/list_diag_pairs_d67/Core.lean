namespace DiagPairsD67.Core
structure PairPlan where
  len : Nat
  pairs : Nat
def diag : List Nat -> List (Nat × Nat)
  | [] => []
  | x :: xs => (x, x) :: diag xs
theorem diag_length (xs : List Nat) : (diag xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [diag, ih]
theorem diag_fst (xs : List Nat) : (diag xs).map Prod.fst = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [diag, ih]
theorem diag_singleton (x : Nat) : diag [x] = [(x, x)] := rfl
end DiagPairsD67.Core
