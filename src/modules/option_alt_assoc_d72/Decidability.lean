namespace OptAltD72.Decidability
def altOpt {α : Type} (a b : Option α) : Option α :=
  match a with
  | some x => some x
  | none => b
def benchFirst : Option Nat := none
def benchSecond : Option Nat := some 42
theorem bench_fallback : altOpt benchFirst benchSecond = some 42 := rfl
theorem bench_keep : altOpt benchSecond (some 7) = some 42 := rfl
end OptAltD72.Decidability
