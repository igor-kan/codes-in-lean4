namespace SumMapSucc.UnitTests
structure SumPlan where
  total : Nat
  steps : Nat
def sumList : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumList xs
def mapSucc : List Nat -> List Nat
  | [] => []
  | x :: xs => (x + 1) :: mapSucc xs
theorem sum_ground : sumList [1, 2, 3] = 6 := rfl
theorem map_ground : sumList (mapSucc [1, 2, 3]) = 9 := rfl
theorem map_len_ground : (mapSucc [7]).length = 1 := rfl
end SumMapSucc.UnitTests
