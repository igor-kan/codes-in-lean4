namespace SumMapSucc.PropTests
structure SumPlan where
  total : Nat
  steps : Nat
def sumList : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumList xs
def mapSucc : List Nat -> List Nat
  | [] => []
  | x :: xs => (x + 1) :: mapSucc xs
theorem succ_sum_law (xs : List Nat) :
    sumList (mapSucc xs) = sumList xs + xs.length := by
  induction xs with
  | nil => simp [sumList, mapSucc]
  | cons x rest ih =>
      simp [sumList, mapSucc, ih]
      omega
theorem append_law (xs ys : List Nat) :
    sumList (xs ++ ys) = sumList xs + sumList ys := by
  induction xs with
  | nil => simp [sumList]
  | cons x rest ih =>
      simp [sumList, ih]
      omega
theorem map_length_law (xs : List Nat) : (mapSucc xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [mapSucc, ih]
end SumMapSucc.PropTests
