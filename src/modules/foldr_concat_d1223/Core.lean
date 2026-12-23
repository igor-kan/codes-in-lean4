namespace RevSum.Core
def sumNat : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumNat xs
def revList : List Nat -> List Nat
  | [] => []
  | x :: xs => revList xs ++ [x]
theorem sumNat_append (xs ys : List Nat) :
    sumNat (xs ++ ys) = sumNat xs + sumNat ys := by
  induction xs with
  | nil => simp [sumNat]
  | cons x tl ih => simp [sumNat, ih, Nat.add_assoc]
theorem sumNat_rev (xs : List Nat) : sumNat (revList xs) = sumNat xs := by
  induction xs with
  | nil => rfl
  | cons x tl ih =>
      simp [revList, sumNat_append, sumNat, ih, Nat.add_comm]
end RevSum.Core
