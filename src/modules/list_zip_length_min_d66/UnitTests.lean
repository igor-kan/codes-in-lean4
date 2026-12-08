namespace ZipMin.UnitTests
structure ZipPlan where
  leftLen : Nat
  rightLen : Nat
  paired : Nat
def zipMin : List Nat -> List Nat -> List (Nat × Nat)
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x, y) :: zipMin xs ys
theorem zip_ground : zipMin [1, 2, 3] [10, 20] = [(1, 10), (2, 20)] := rfl
theorem zip_empty : zipMin ([] : List Nat) [1, 2] = [] := rfl
theorem zip_len_ground : (zipMin [1, 2] [3, 4, 5]).length = 2 := rfl
end ZipMin.UnitTests
