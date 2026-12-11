namespace ZipLenD69.Core
structure ZipPlan where
  left : Nat
  right : Nat
theorem zip_length (xs ys : List Nat) :
    (xs.zip ys).length = min xs.length ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
      cases ys with
      | nil => simp
      | cons y ys =>
          simp [ih]
          omega
theorem zip_nil_left (ys : List Nat) : ([] : List Nat).zip ys = [] := rfl
theorem zip_nil_right (xs : List Nat) : xs.zip ([] : List Nat) = [] := by
  cases xs <;> rfl
end ZipLenD69.Core
