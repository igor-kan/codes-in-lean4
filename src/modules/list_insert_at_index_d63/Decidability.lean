namespace InsAt.Decidability
structure InsertAtPlan where
  index : Nat
  value : Nat
def insertAt (n x : Nat) : List Nat -> List Nat
  | [] => [x]
  | y :: ys =>
      match n with
      | 0 => x :: y :: ys
      | k + 1 => y :: insertAt k x ys
def benchInput : List Nat := [10, 20, 30, 40, 50]
theorem bench_length : (insertAt 2 99 benchInput).length = 6 := rfl
theorem bench_layout : insertAt 2 99 benchInput = [10, 20, 99, 30, 40, 50] := rfl
end InsAt.Decidability
