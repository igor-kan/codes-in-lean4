namespace CountFilter.Decidability
structure CountPlan where
  trues : Nat
  total : Nat
def countTrue : List Bool -> Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
def keepTrue : List Bool -> List Bool
  | [] => []
  | b :: bs => if b then b :: keepTrue bs else keepTrue bs
def benchInput : List Bool := [true, true, false, true]
theorem bench_count : countTrue benchInput = 3 := rfl
theorem bench_keep : (keepTrue benchInput).length = 3 := rfl
end CountFilter.Decidability
