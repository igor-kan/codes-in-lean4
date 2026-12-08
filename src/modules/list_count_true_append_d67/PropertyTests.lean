namespace CountTrueD67.PropTests
structure CountPlan where
  len : Nat
  ones : Nat
def countTrue : List Bool -> Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
theorem append_law (xs ys : List Bool) :
    countTrue (xs ++ ys) = countTrue xs + countTrue ys := by
  induction xs with
  | nil => simp [countTrue]
  | cons b bs ih => cases b <;> simp [countTrue, ih] <;> omega
theorem length_bound (xs : List Bool) : countTrue xs <= xs.length := by
  induction xs with
  | nil => simp [countTrue]
  | cons b bs ih => cases b <;> simp [countTrue] <;> omega
end CountTrueD67.PropTests
