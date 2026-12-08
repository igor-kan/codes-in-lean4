namespace ZipMin.Core
structure ZipPlan where
  leftLen : Nat
  rightLen : Nat
  paired : Nat
def zipMin : List Nat -> List Nat -> List (Nat × Nat)
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x, y) :: zipMin xs ys
theorem zipMin_length_le_left (xs ys : List Nat) :
    (zipMin xs ys).length <= xs.length := by
  induction xs generalizing ys with
  | nil => simp [zipMin]
  | cons x rest ih =>
      cases ys with
      | nil => simp [zipMin]
      | cons y ys =>
          simp only [zipMin, List.length_cons]
          exact Nat.succ_le_succ (ih ys)
theorem zipMin_length_le_right (xs ys : List Nat) :
    (zipMin xs ys).length <= ys.length := by
  induction ys generalizing xs with
  | nil =>
      cases xs <;> simp [zipMin]
  | cons y ys ih =>
      cases xs with
      | nil => simp [zipMin]
      | cons x xs =>
          simp only [zipMin, List.length_cons]
          exact Nat.succ_le_succ (ih xs)
theorem zipMin_nil_left (ys : List Nat) : zipMin [] ys = [] := by
  cases ys <;> rfl
end ZipMin.Core
