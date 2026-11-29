namespace InsLen.UnitTests
structure InsertPlan where
  value : Nat
  width : Nat
def insN (x : Nat) : List Nat -> List Nat
  | [] => [x]
  | y :: ys => if x <= y then x :: y :: ys else y :: insN x ys
theorem insert_singleton : insN 3 [] = [3] := rfl
theorem insert_front : insN 1 [2, 5] = [1, 2, 5] := rfl
theorem insert_middle : insN 4 [1, 2, 5] = [1, 2, 4, 5] := rfl
theorem insert_back : insN 9 [1, 2] = [1, 2, 9] := rfl
end InsLen.UnitTests
