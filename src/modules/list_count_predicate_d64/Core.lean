namespace CtPred.Core
structure CountPlan where
  hits : Nat
  total : Nat
def count (p : Nat -> Bool) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + count p xs
theorem count_le_length (p : Nat -> Bool) (xs : List Nat) :
    count p xs <= xs.length := by
  induction xs with
  | nil => simp [count]
  | cons x rest ih =>
      simp only [count, List.length_cons]
      split <;> omega
theorem count_append (p : Nat -> Bool) (xs ys : List Nat) :
    count p (xs ++ ys) = count p xs + count p ys := by
  induction xs with
  | nil => simp [count]
  | cons x rest ih => simp [count, ih, Nat.add_assoc]
theorem count_nonneg (p : Nat -> Bool) (xs : List Nat) : 0 <= count p xs := Nat.zero_le _
end CtPred.Core
