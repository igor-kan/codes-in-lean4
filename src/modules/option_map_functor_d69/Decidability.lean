namespace OptMapD69.Decidability
def mapOpt (f : Nat -> Nat) : Option Nat -> Option Nat
  | none => none
  | some x => some (f x)
theorem bench_square : mapOpt (fun x => x * x) (some 9) = some 81 := rfl
theorem bench_shift : mapOpt (fun x => x + 100) (some 23) = some 123 := rfl
end OptMapD69.Decidability
