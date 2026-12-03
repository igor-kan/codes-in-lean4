namespace SumMapSucc.Core
structure SumPlan where
  total : Nat
  steps : Nat
def sumList : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumList xs
def mapSucc : List Nat -> List Nat
  | [] => []
  | x :: xs => (x + 1) :: mapSucc xs
theorem sumList_mapSucc (xs : List Nat) :
    sumList (mapSucc xs) = sumList xs + xs.length := by
  induction xs with
  | nil => simp [sumList, mapSucc]
  | cons x rest ih =>
      simp [sumList, mapSucc, ih]
      omega
theorem sumList_append (xs ys : List Nat) :
    sumList (xs ++ ys) = sumList xs + sumList ys := by
  induction xs with
  | nil => simp [sumList]
  | cons x rest ih =>
      simp [sumList, ih]
      omega
theorem mapSucc_length (xs : List Nat) : (mapSucc xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [mapSucc, ih]
end SumMapSucc.Core
