/-! # ds_option_monad_13
Option functor and monad law proofs module #13.
-/
theorem opt_map_id_13 {α : Type} (o : Option α) : o.map id = o := by
  cases o <;> rfl

theorem opt_map_comp_13 {α β γ : Type} (f : β → γ) (g : α → β) (o : Option α) :
    o.map (f ∘ g) = (o.map g).map f := by
  cases o <;> rfl

theorem opt_bind_some_left_13 {α β : Type} (x : α) (f : α → Option β) :
    (some x).bind f = f x := rfl

theorem opt_bind_some_right_13 {α : Type} (o : Option α) :
    o.bind some = o := by
  cases o <;> rfl

theorem opt_bind_assoc_13 {α β γ : Type} (o : Option α)
    (f : α → Option β) (g : β → Option γ) :
    (o.bind f).bind g = o.bind (fun x => (f x).bind g) := by
  cases o <;> rfl
