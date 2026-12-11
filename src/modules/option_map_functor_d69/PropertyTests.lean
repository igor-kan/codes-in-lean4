namespace OptMapD69.PropTests
def mapOpt (f : Nat -> Nat) : Option Nat -> Option Nat
  | none => none
  | some x => some (f x)
theorem identity_law (o : Option Nat) : mapOpt (fun x => x) o = o := by
  cases o <;> rfl
theorem compose_law (f g : Nat -> Nat) (o : Option Nat) :
    mapOpt g (mapOpt f o) = mapOpt (fun x => g (f x)) o := by
  cases o <;> rfl
end OptMapD69.PropTests
