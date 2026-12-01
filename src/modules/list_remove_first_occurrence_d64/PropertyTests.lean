namespace RemFirst.PropTests
structure RemovePlan where
  target : Nat
  size : Nat
def removeFirst (target : Nat) : List Nat -> List Nat
  | [] => []
  | x :: xs => if x = target then xs else x :: removeFirst target xs
theorem length_bound (t : Nat) (xs : List Nat) :
    (removeFirst t xs).length <= xs.length := by
  induction xs with
  | nil => simp [removeFirst]
  | cons x rest ih =>
      simp only [removeFirst, List.length_cons]
      split <;> simp <;> omega
theorem absent_idempotent (t : Nat) (xs : List Nat) (h : t ∉ xs) :
    removeFirst t xs = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
      have hx : x ≠ t := by
        intro hh; exact h (by simp [hh])
      have hr : t ∉ rest := by
        intro hh; exact h (by simp [hh])
      simp [removeFirst, hx, ih hr]
theorem head_drop (t : Nat) (xs : List Nat) :
    removeFirst t (t :: xs) = xs := by simp [removeFirst]
end RemFirst.PropTests
