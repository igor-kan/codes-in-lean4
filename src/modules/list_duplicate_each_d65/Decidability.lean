namespace DupEach.Decidability
structure DupPlan where
  inputLen : Nat
  outputLen : Nat
def dupEach : List Nat -> List Nat
  | [] => []
  | x :: xs => x :: x :: dupEach xs
def benchInput : List Nat := [3, 4, 5]
theorem bench_len : (dupEach benchInput).length = 6 := rfl
theorem bench_layout : dupEach benchInput = [3, 3, 4, 4, 5, 5] := rfl
end DupEach.Decidability
