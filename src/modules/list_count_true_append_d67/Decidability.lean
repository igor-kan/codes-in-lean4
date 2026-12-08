namespace CountTrueD67.Decidability
structure CountPlan where
  len : Nat
  ones : Nat
def countTrue : List Bool -> Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
def benchInput : List Bool := [true, true, false, true]
theorem bench_count : countTrue benchInput = 3 := rfl
theorem bench_len : benchInput.length = 4 := rfl
end CountTrueD67.Decidability
