namespace EnumIdx.Decidability
structure EnumPlan where
  start : Nat
  count : Nat
def enumerateFrom (start : Nat) : List Nat -> List (Nat × Nat)
  | [] => []
  | x :: xs => (start, x) :: enumerateFrom (start + 1) xs
def benchInput : List Nat := [11, 22, 33]
theorem bench_length : (enumerateFrom 100 benchInput).length = 3 := rfl
theorem bench_layout : enumerateFrom 7 benchInput = [(7, 11), (8, 22), (9, 33)] := rfl
end EnumIdx.Decidability
