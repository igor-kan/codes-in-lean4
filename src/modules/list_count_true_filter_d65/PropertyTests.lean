namespace CountFilter.PropTests
structure CountPlan where
  trues : Nat
  total : Nat
def countTrue : List Bool -> Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
def keepTrue : List Bool -> List Bool
  | [] => []
  | b :: bs => if b then b :: keepTrue bs else keepTrue bs
theorem filter_length_law (xs : List Bool) :
    countTrue xs = (keepTrue xs).length := by
  induction xs with
  | nil => rfl
  | cons b rest ih =>
      simp only [countTrue, keepTrue, List.length_cons]
      split <;> simp [ih] <;> omega
theorem append_law (xs ys : List Bool) :
    countTrue (xs ++ ys) = countTrue xs + countTrue ys := by
  induction xs with
  | nil => simp [countTrue]
  | cons b rest ih =>
      simp [countTrue, ih]
      omega
theorem nil_law : keepTrue ([] : List Bool) = [] := rfl
end CountFilter.PropTests
