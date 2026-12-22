namespace OptAltD72.PropTests
def altOpt {α : Type} (a b : Option α) : Option α :=
  match a with
  | some x => some x
  | none => b
theorem none_law {α : Type} (b : Option α) : altOpt none b = b := rfl
theorem idem_law {α : Type} (a : Option α) : altOpt a a = a := by
  cases a with
  | none => rfl
  | some x => rfl
theorem assoc_law {α : Type} (a b c : Option α) :
    altOpt (altOpt a b) c = altOpt a (altOpt b c) := by
  cases a with
  | none => rfl
  | some x => rfl
end OptAltD72.PropTests
