namespace InsLen.Decidability
structure InsertPlan where
  value : Nat
  width : Nat
def insN (x : Nat) : List Nat -> List Nat
  | [] => [x]
  | y :: ys => if x <= y then x :: y :: ys else y :: insN x ys
def benchInput : List Nat := [2, 4, 6, 8, 10]
theorem bench_width : (insN 5 benchInput).length = 6 := rfl
theorem bench_layout : insN 5 benchInput = [2, 4, 5, 6, 8, 10] := rfl
end InsLen.Decidability
