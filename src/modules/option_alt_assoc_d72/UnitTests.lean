namespace OptAltD72.UnitTests
def altOpt {α : Type} (a b : Option α) : Option α :=
  match a with
  | some x => some x
  | none => b
theorem un_some : altOpt (some 3) (some 4) = some 3 := rfl
theorem un_none : altOpt (none : Option Nat) (some 4) = some 4 := rfl
theorem un_idem : altOpt (some 9) (none : Option Nat) = some 9 := rfl
end OptAltD72.UnitTests
