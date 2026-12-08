namespace ProdRev.Core
structure ProdPlan where
  len : Nat
  value : Nat
def prodList : List Nat -> Nat
  | [] => 1
  | x :: xs => x * prodList xs
theorem prodList_append (xs ys : List Nat) :
    prodList (xs ++ ys) = prodList xs * prodList ys := by
  induction xs with
  | nil => simp [prodList]
  | cons x rest ih => simp [prodList, ih, Nat.mul_assoc]
theorem prodList_reverse (xs : List Nat) : prodList xs.reverse = prodList xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
      rw [List.reverse_cons, prodList_append, ih]
      simp only [prodList, Nat.mul_one]
      exact Nat.mul_comm _ _
theorem prodList_singleton (x : Nat) : prodList [x] = x := by simp [prodList]
end ProdRev.Core
