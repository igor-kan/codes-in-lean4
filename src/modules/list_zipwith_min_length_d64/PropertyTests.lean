namespace ZipMin.PropTests
structure ZipPlan where
  left : Nat
  right : Nat
def zipAdd : List Nat -> List Nat -> List (Nat × Nat)
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x, y) :: zipAdd xs ys
theorem left_bound (xs ys : List Nat) : (zipAdd xs ys).length <= xs.length := by
  induction xs generalizing ys with
  | nil => simp [zipAdd]
  | cons x rest ih =>
      cases ys with
      | nil => simp [zipAdd]
      | cons y rest2 => simp [zipAdd, ih rest2]
theorem right_bound (xs ys : List Nat) : (zipAdd xs ys).length <= ys.length := by
  induction xs generalizing ys with
  | nil => simp [zipAdd]
  | cons x rest ih =>
      cases ys with
      | nil => simp [zipAdd]
      | cons y rest2 => simp [zipAdd, ih rest2]
theorem nil_right (xs : List Nat) : zipAdd xs [] = [] := by
  cases xs <;> rfl
end ZipMin.PropTests
