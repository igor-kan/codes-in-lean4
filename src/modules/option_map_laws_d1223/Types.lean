namespace OptFunc.Types
def optMap {α β : Type} (f : α -> β) : Option α -> Option β
  | none => none
  | some x => some (f x)
def moduleSlug : String := "option_map_laws_d1223"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end OptFunc.Types
