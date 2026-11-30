namespace ScanLen.UnitTests
structure ScanPlan where
  initial : Nat
  steps : Nat
def scanlN (f : Nat -> Nat -> Nat) (init : Nat) : List Nat -> List Nat
  | [] => [init]
  | x :: xs => init :: scanlN f (f init x) xs
theorem scan_plus : scanlN (fun a b => a + b) 0 [1, 2, 3] = [0, 1, 3, 6] := rfl
theorem scan_mul : scanlN (fun a b => a * b) 1 [2, 3] = [1, 2, 6] := rfl
theorem scan_empty : scanlN (fun a b => a + b) 5 [] = [5] := rfl
theorem scan_length_four : (scanlN (fun a b => a + b) 0 [1, 2, 3, 4]).length = 5 := rfl
end ScanLen.UnitTests
