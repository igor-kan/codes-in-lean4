namespace ZipLenD69.PropTests
theorem length_law (xs ys : List Nat) :
    (xs.zip ys).length = min xs.length ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
      cases ys with
      | nil => simp
      | cons y ys =>
          simp [ih]
          omega
theorem empty_right_law (xs : List Nat) : xs.zip ([] : List Nat) = [] := by
  cases xs <;> rfl
end ZipLenD69.PropTests
