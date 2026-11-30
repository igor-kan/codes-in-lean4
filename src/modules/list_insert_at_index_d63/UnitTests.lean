namespace InsAt.UnitTests
structure InsertAtPlan where
  index : Nat
  value : Nat
def insertAt (n x : Nat) : List Nat -> List Nat
  | [] => [x]
  | y :: ys =>
      match n with
      | 0 => x :: y :: ys
      | k + 1 => y :: insertAt k x ys
theorem insert_front : insertAt 0 9 [1, 2, 3] = [9, 1, 2, 3] := rfl
theorem insert_middle : insertAt 2 9 [1, 2, 3] = [1, 2, 9, 3] := rfl
theorem insert_end : insertAt 3 9 [1, 2, 3] = [1, 2, 3, 9] := rfl
theorem insert_beyond : insertAt 9 5 [1] = [1, 5] := rfl
end InsAt.UnitTests
