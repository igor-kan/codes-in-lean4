namespace RevInvD70.PropTests
def rev : List Nat -> List Nat
  | [] => []
  | x :: xs => rev xs ++ [x]
theorem rev_append (xs ys : List Nat) :
    rev (xs ++ ys) = rev ys ++ rev xs := by
  induction xs with
  | nil => simp [rev]
  | cons x xs ih => simp [rev, ih, List.append_assoc]
theorem involutive_law (xs : List Nat) : rev (rev xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [rev, rev_append, ih]
theorem nil_law : rev ([] : List Nat) = [] := rfl
end RevInvD70.PropTests
