namespace EnumIdx.UnitTests
structure EnumPlan where
  start : Nat
  count : Nat
def enumerateFrom (start : Nat) : List Nat -> List (Nat × Nat)
  | [] => []
  | x :: xs => (start, x) :: enumerateFrom (start + 1) xs
theorem enum_ground : enumerateFrom 5 [7, 8] = [(5, 7), (6, 8)] := rfl
theorem enum_empty : enumerateFrom 3 [] = [] := rfl
theorem enum_length_ground : (enumerateFrom 0 [9, 9, 9]).length = 3 := rfl
end EnumIdx.UnitTests
