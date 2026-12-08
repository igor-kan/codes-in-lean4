namespace ZipMin.Decidability
structure ZipPlan where
  leftLen : Nat
  rightLen : Nat
  paired : Nat
def zipMin : List Nat -> List Nat -> List (Nat × Nat)
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x, y) :: zipMin xs ys
def benchLeft : List Nat := [1, 2, 3]
def benchRight : List Nat := [7, 8]
theorem bench_pairs : zipMin benchLeft benchRight = [(1, 7), (2, 8)] := rfl
theorem bench_len : (zipMin benchLeft benchRight).length = 2 := rfl
end ZipMin.Decidability
