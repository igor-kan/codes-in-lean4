namespace OptMapD69.UnitTests
def mapOpt (f : Nat -> Nat) : Option Nat -> Option Nat
  | none => none
  | some x => some (f x)
theorem map_some_ground : mapOpt (fun x => x + 1) (some 4) = some 5 := rfl
theorem map_none_ground : mapOpt (fun x => x + 1) none = none := rfl
theorem map_double_ground : mapOpt (fun x => x * 2) (some 6) = some 12 := rfl
end OptMapD69.UnitTests
