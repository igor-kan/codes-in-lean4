namespace ScanLen.Core
structure ScanPlan where
  initial : Nat
  steps : Nat
def scanlN (f : Nat -> Nat -> Nat) (init : Nat) : List Nat -> List Nat
  | [] => [init]
  | x :: xs => init :: scanlN f (f init x) xs
theorem scanlN_length (f : Nat -> Nat -> Nat) (init : Nat) (xs : List Nat) :
    (scanlN f init xs).length = xs.length + 1 := by
  induction xs generalizing init with
  | nil => rfl
  | cons x xs ih => simp [scanlN, ih]
theorem scanlN_mem_init (f : Nat -> Nat -> Nat) (init : Nat) (xs : List Nat) :
    init ∈ scanlN f init xs := by
  cases xs with
  | nil => simp [scanlN]
  | cons x xs => simp [scanlN]
theorem scanlN_nil (f : Nat -> Nat -> Nat) (init : Nat) : scanlN f init [] = [init] := rfl
example : scanlN (fun a b => a + b) 0 [1, 2, 3] = [0, 1, 3, 6] := rfl
example : scanlN (fun a b => a * b) 1 [2, 3] = [1, 2, 6] := rfl
end ScanLen.Core
