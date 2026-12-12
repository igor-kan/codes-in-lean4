namespace RevInvD70.Decidability
def rev : List Nat -> List Nat
  | [] => []
  | x :: xs => rev xs ++ [x]
def benchInput : List Nat := [9, 8, 7, 6]
theorem bench_rev : rev benchInput = [6, 7, 8, 9] := rfl
theorem bench_len : (rev benchInput).length = 4 := rfl
end RevInvD70.Decidability
