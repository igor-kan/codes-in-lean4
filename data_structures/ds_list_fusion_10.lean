/-! # ds_list_fusion_10
List algebraic laws (map fusion, reverse involution, fold/length preservation) #10.
-/
theorem rev_append_10 {α : Type} (xs ys : List α) :
    (xs ++ ys).reverse = ys.reverse ++ xs.reverse := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, List.append_assoc]

theorem rev_rev_10 {α : Type} (xs : List α) : xs.reverse.reverse = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.reverse_cons, ih]

theorem rev_length_10 {α : Type} (xs : List α) : xs.reverse.length = xs.length := by
  simp
