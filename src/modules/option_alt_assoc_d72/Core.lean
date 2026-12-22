namespace OptAltD72.Core
def altOpt {α : Type} (a b : Option α) : Option α :=
  match a with
  | some x => some x
  | none => b
theorem alt_none_left {α : Type} (b : Option α) : altOpt none b = b := rfl
theorem alt_some_left {α : Type} (x : α) (b : Option α) : altOpt (some x) b = some x := rfl
theorem alt_idem {α : Type} (a : Option α) : altOpt a a = a := by
  cases a with
  | none => rfl
  | some x => rfl
theorem alt_assoc {α : Type} (a b c : Option α) :
    altOpt (altOpt a b) c = altOpt a (altOpt b c) := by
  cases a with
  | none => rfl
  | some x => rfl
end OptAltD72.Core
