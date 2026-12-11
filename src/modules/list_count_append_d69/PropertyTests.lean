namespace CountAppendD69.PropTests
def countN (a : Nat) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if x = a then 1 else 0) + countN a xs
theorem append_law (a : Nat) (xs ys : List Nat) :
    countN a (xs ++ ys) = countN a xs + countN a ys := by
  induction xs with
  | nil => simp [countN]
  | cons x xs ih =>
      by_cases h : x = a <;> simp [countN, h, ih] <;> omega
theorem nil_left_law (a : Nat) (xs : List Nat) : countN a ([] ++ xs) = countN a xs := by
  simp [countN]
end CountAppendD69.PropTests
