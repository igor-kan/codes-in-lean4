namespace CountAppendD69.UnitTests
def countN (a : Nat) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if x = a then 1 else 0) + countN a xs
theorem count_ground : countN 3 [3, 1, 3, 2, 3] = 3 := rfl
theorem count_absent : countN 9 [1, 2, 3] = 0 := rfl
theorem count_empty : countN 1 ([] : List Nat) = 0 := rfl
end CountAppendD69.UnitTests
