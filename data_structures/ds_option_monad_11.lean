/-! # ds_option_monad_11
Option functor and monad law proofs module #11.
-/
theorem opt_map_id_11 {α : Type} (o : Option α) : o.map id = o := by
  cases o <;> rfl

theorem opt_map_comp_11 {α β γ : Type} (f : β → γ) (g : α → β) (o : Option α) :
    o.map (f ∘ g) = (o.map g).map f := by
  cases o <;> rfl

theorem opt_bind_some_left_11 {α β : Type} (x : α) (f : α → Option β) :
    (some x).bind f = f x := rfl

theorem opt_bind_some_right_11 {α : Type} (o : Option α) :
    o.bind some = o := by
  cases o <;> rfl

theorem opt_bind_assoc_11 {α β γ : Type} (o : Option α)
    (f : α → Option β) (g : β → Option γ) :
    (o.bind f).bind g = o.bind (fun x => (f x).bind g) := by
  cases o <;> rfl
