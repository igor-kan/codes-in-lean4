namespace ListFilt24.Core
def filt {α : Type} (p : α -> Bool) : List α -> List α
  | [] => []
  | x :: xs => if p x then x :: filt p xs else filt p xs
theorem filt_len_le {α : Type} (p : α -> Bool) (xs : List α) :
    (filt p xs).length <= xs.length := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons x tl ih =>
      by_cases h : p x <;> simp [filt, h] <;> omega
theorem filt_idem {α : Type} (p : α -> Bool) (xs : List α) :
    filt p (filt p xs) = filt p xs := by
  induction xs with
  | nil => rfl
  | cons x tl ih =>
      by_cases h : p x <;> simp [filt, h, ih]
end ListFilt24.Core
