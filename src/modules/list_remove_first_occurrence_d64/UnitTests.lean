namespace RemFirst.UnitTests
structure RemovePlan where
  target : Nat
  size : Nat
def removeFirst (target : Nat) : List Nat -> List Nat
  | [] => []
  | x :: xs => if x = target then xs else x :: removeFirst target xs
theorem remove_ground : removeFirst 2 [1, 2, 3, 2] = [1, 3, 2] := rfl
theorem remove_absent : removeFirst 9 [1, 2, 3] = [1, 2, 3] := rfl
theorem remove_head : removeFirst 1 [1, 2] = [2] := by simp [removeFirst]
end RemFirst.UnitTests
