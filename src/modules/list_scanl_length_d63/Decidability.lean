namespace ScanLen.Decidability
structure ScanPlan where
  initial : Nat
  steps : Nat
def scanlN (f : Nat -> Nat -> Nat) (init : Nat) : List Nat -> List Nat
  | [] => [init]
  | x :: xs => init :: scanlN f (f init x) xs
def benchInput : List Nat := [1, 2, 3, 4, 5]
theorem bench_length : (scanlN (fun a b => a + b) 0 benchInput).length = 6 := rfl
theorem bench_prefix : scanlN (fun a b => a + b) 0 benchInput = [0, 1, 3, 6, 10, 15] := rfl
end ScanLen.Decidability
