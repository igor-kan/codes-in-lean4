namespace ZipMin.Decidability
structure ZipPlan where
  left : Nat
  right : Nat
def zipAdd : List Nat -> List Nat -> List (Nat × Nat)
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x, y) :: zipAdd xs ys
def benchInput : List Nat := [1, 2, 3, 4]
theorem bench_length : (zipAdd benchInput [10, 20, 30]).length = 3 := rfl
theorem bench_pair : zipAdd benchInput [10, 20, 30, 40] =
    [(1, 10), (2, 20), (3, 30), (4, 40)] := rfl
end ZipMin.Decidability
