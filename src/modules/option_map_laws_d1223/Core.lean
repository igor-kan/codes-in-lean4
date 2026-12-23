namespace OptFunc.Core
def optMap {α β : Type} (f : α -> β) : Option α -> Option β
  | none => none
  | some x => some (f x)
theorem optMap_id {α : Type} (m : Option α) : optMap (fun x => x) m = m := by
  cases m <;> rfl
theorem optMap_comp {α β γ : Type} (f : β -> γ) (g : α -> β) (m : Option α) :
    optMap f (optMap g m) = optMap (fun x => f (g x)) m := by
  cases m <;> rfl
end OptFunc.Core
