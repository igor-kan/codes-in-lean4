namespace ProdRev.PropTests
structure ProdPlan where
  len : Nat
  value : Nat
def prodList : List Nat -> Nat
  | [] => 1
  | x :: xs => x * prodList xs
theorem append_law (xs ys : List Nat) :
    prodList (xs ++ ys) = prodList xs * prodList ys := by
  induction xs with
  | nil => simp [prodList]
  | cons x rest ih => simp [prodList, ih, Nat.mul_assoc]
theorem reverse_law (xs : List Nat) : prodList xs.reverse = prodList xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
      rw [List.reverse_cons, append_law, ih]
      simp only [prodList, Nat.mul_one]
      exact Nat.mul_comm _ _
end ProdRev.PropTests
