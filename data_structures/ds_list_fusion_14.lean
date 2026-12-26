/-! # ds_list_fusion_14
List algebraic laws (map fusion, reverse involution, fold/length preservation) #14.
-/
theorem filter_length_le_14 {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases h : p x <;> simp [List.filter, h] <;> omega

theorem filter_idem_14 {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).filter p = xs.filter p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : p x <;> simp [List.filter, h, ih]
