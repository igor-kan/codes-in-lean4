namespace RevInv.UnitTests
structure RevPlan where
  length : Nat
  pivot : Nat
def revN : List Nat -> List Nat
  | [] => []
  | x :: xs => revN xs ++ [x]
theorem reverse_empty : revN [] = [] := rfl
theorem reverse_three : revN [1, 2, 3] = [3, 2, 1] := rfl
theorem reverse_involution : revN (revN [4, 5]) = [4, 5] := rfl
theorem reverse_length : (revN [1, 2, 3, 4]).length = 4 := rfl
end RevInv.UnitTests
