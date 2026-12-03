namespace DupEach.UnitTests
structure DupPlan where
  inputLen : Nat
  outputLen : Nat
def dupEach : List Nat -> List Nat
  | [] => []
  | x :: xs => x :: x :: dupEach xs
theorem dup_ground : dupEach [1, 2] = [1, 1, 2, 2] := rfl
theorem dup_empty : dupEach ([] : List Nat) = [] := rfl
theorem dup_len_ground : (dupEach [1, 2]).length = 4 := rfl
end DupEach.UnitTests
