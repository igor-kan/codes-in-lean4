namespace ZipMin.UnitTests
structure ZipPlan where
  left : Nat
  right : Nat
def zipAdd : List Nat -> List Nat -> List (Nat × Nat)
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x, y) :: zipAdd xs ys
theorem zip_ground : zipAdd [1, 2, 3] [4, 5, 6] = [(1, 4), (2, 5), (3, 6)] := rfl
theorem zip_short : zipAdd [1, 2, 3] [4, 5] = [(1, 4), (2, 5)] := rfl
theorem zip_left_empty : zipAdd [] [1, 2] = [] := rfl
end ZipMin.UnitTests
