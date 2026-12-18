namespace ListIncD71.Decidability
def incAll : List Nat -> List Nat
  | [] => []
  | x :: xs => (x + 1) :: incAll xs
def benchInput : List Nat := [3, 4, 5]
theorem bench_inc : incAll benchInput = [4, 5, 6] := rfl
theorem bench_len : (incAll benchInput).length = 3 := rfl
end ListIncD71.Decidability
