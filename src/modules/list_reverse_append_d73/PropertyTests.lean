namespace RevAppD73.PropTests
def revN : List Nat -> List Nat
  | [] => []
  | x :: xs => revN xs ++ [x]
theorem append_law (xs ys : List Nat) :
    revN (xs ++ ys) = revN ys ++ revN xs := by
  induction xs with
  | nil => simp [revN]
  | cons x xs ih =>
      simp only [List.cons_append, revN, ih]
      rw [List.append_assoc]
theorem length_law (xs : List Nat) : (revN xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [revN, ih]
end RevAppD73.PropTests
