namespace SumMapSucc.Decidability
structure SumPlan where
  total : Nat
  steps : Nat
def sumList : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumList xs
def mapSucc : List Nat -> List Nat
  | [] => []
  | x :: xs => (x + 1) :: mapSucc xs
def benchInput : List Nat := [5, 10, 15, 20]
theorem bench_sum : sumList benchInput = 50 := rfl
theorem bench_map_sum : sumList (mapSucc benchInput) = 54 := rfl
theorem bench_length : benchInput.length = 4 := rfl
end SumMapSucc.Decidability
