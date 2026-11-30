namespace ScanLen.PropTests
structure ScanPlan where
  initial : Nat
  steps : Nat
def scanlN (f : Nat -> Nat -> Nat) (init : Nat) : List Nat -> List Nat
  | [] => [init]
  | x :: xs => init :: scanlN f (f init x) xs
theorem length_law (f : Nat -> Nat -> Nat) (init : Nat) (xs : List Nat) :
    (scanlN f init xs).length = xs.length + 1 := by
  induction xs generalizing init with
  | nil => rfl
  | cons x xs ih => simp [scanlN, ih]
theorem init_membership (f : Nat -> Nat -> Nat) (init : Nat) (xs : List Nat) :
    init ∈ scanlN f init xs := by
  cases xs with
  | nil => simp [scanlN]
  | cons x xs => simp [scanlN]
theorem nil_law (f : Nat -> Nat -> Nat) (init : Nat) : scanlN f init [] = [init] := rfl
end ScanLen.PropTests
