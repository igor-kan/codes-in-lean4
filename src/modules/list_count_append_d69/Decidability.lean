namespace CountAppendD69.Decidability
def countN (a : Nat) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if x = a then 1 else 0) + countN a xs
def benchInput : List Nat := [1, 1, 2, 2, 2]
theorem bench_count : countN 2 benchInput = 3 := rfl
theorem bench_len : benchInput.length = 5 := rfl
end CountAppendD69.Decidability
