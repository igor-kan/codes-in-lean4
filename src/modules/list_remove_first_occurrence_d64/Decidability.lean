namespace RemFirst.Decidability
structure RemovePlan where
  target : Nat
  size : Nat
def removeFirst (target : Nat) : List Nat -> List Nat
  | [] => []
  | x :: xs => if x = target then xs else x :: removeFirst target xs
def benchInput : List Nat := [4, 5, 4, 6]
theorem bench_layout : removeFirst 4 benchInput = [5, 4, 6] := rfl
theorem bench_length : (removeFirst 5 benchInput).length = 3 := rfl
end RemFirst.Decidability
