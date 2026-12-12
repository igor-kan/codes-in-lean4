namespace RevInvD70.Core
structure RevPlan where
  front : Nat
  back : Nat
def rev : List Nat -> List Nat
  | [] => []
  | x :: xs => rev xs ++ [x]
theorem rev_append (xs ys : List Nat) :
    rev (xs ++ ys) = rev ys ++ rev xs := by
  induction xs with
  | nil => simp [rev]
  | cons x xs ih => simp [rev, ih, List.append_assoc]
theorem rev_involutive (xs : List Nat) : rev (rev xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [rev, rev_append, ih]
end RevInvD70.Core
