/-! # ds_list_fusion_15
List algebraic laws (map fusion, reverse involution, fold/length preservation) #15.
-/
theorem map_comp_15 {α β γ : Type} (f : β → γ) (g : α → β) (xs : List α) :
    xs.map (f ∘ g) = (xs.map g).map f := by
  induction xs with
  | nil => rfl
  | cons x xs ih => dsimp [List.map, Function.comp]; rw [ih]

theorem map_id_15 {α : Type} (xs : List α) : xs.map id = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.map, ih]

theorem map_length_15 {α β : Type} (f : α → β) (xs : List α) :
    (xs.map f).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.map, ih]
