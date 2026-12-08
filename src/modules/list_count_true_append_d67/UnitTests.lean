namespace CountTrueD67.UnitTests
structure CountPlan where
  len : Nat
  ones : Nat
def countTrue : List Bool -> Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
theorem count_ground : countTrue [true, false, true, true] = 3 := rfl
theorem count_empty : countTrue ([] : List Bool) = 0 := rfl
theorem count_false : countTrue [false, false] = 0 := rfl
end CountTrueD67.UnitTests
