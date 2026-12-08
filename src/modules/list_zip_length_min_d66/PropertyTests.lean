namespace ZipMin.PropTests
structure ZipPlan where
  leftLen : Nat
  rightLen : Nat
  paired : Nat
def zipMin : List Nat -> List Nat -> List (Nat × Nat)
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x, y) :: zipMin xs ys
theorem bound_left (xs ys : List Nat) : (zipMin xs ys).length <= xs.length := by
  induction xs generalizing ys with
  | nil => simp [zipMin]
  | cons x rest ih =>
      cases ys with
      | nil => simp [zipMin]
      | cons y ys =>
          simp only [zipMin, List.length_cons]
          exact Nat.succ_le_succ (ih ys)
theorem bound_right (xs ys : List Nat) : (zipMin xs ys).length <= ys.length := by
  induction ys generalizing xs with
  | nil => cases xs <;> simp [zipMin]
  | cons y ys ih =>
      cases xs with
      | nil => simp [zipMin]
      | cons x xs =>
          simp only [zipMin, List.length_cons]
          exact Nat.succ_le_succ (ih xs)
end ZipMin.PropTests
