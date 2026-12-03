namespace CountFilter.UnitTests
structure CountPlan where
  trues : Nat
  total : Nat
def countTrue : List Bool -> Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
def keepTrue : List Bool -> List Bool
  | [] => []
  | b :: bs => if b then b :: keepTrue bs else keepTrue bs
theorem count_ground : countTrue [true, false, true] = 2 := rfl
theorem keep_len_ground : (keepTrue [true, false, true]).length = 2 := rfl
theorem count_empty : countTrue ([] : List Bool) = 0 := rfl
end CountFilter.UnitTests
