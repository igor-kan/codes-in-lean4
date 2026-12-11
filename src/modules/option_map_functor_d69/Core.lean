namespace OptMapD69.Core
structure OptPlan where
  present : Bool
  payload : Nat
def mapOpt (f : Nat -> Nat) : Option Nat -> Option Nat
  | none => none
  | some x => some (f x)
theorem mapOpt_id (o : Option Nat) : mapOpt (fun x => x) o = o := by
  cases o <;> rfl
theorem mapOpt_comp (f g : Nat -> Nat) (o : Option Nat) :
    mapOpt g (mapOpt f o) = mapOpt (fun x => g (f x)) o := by
  cases o <;> rfl
theorem mapOpt_none (f : Nat -> Nat) : mapOpt f none = none := rfl
end OptMapD69.Core
