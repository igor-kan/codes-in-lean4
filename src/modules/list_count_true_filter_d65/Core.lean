namespace CountFilter.Core
structure CountPlan where
  trues : Nat
  total : Nat
def countTrue : List Bool -> Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
def keepTrue : List Bool -> List Bool
  | [] => []
  | b :: bs => if b then b :: keepTrue bs else keepTrue bs
theorem countTrue_eq_length_keepTrue (xs : List Bool) :
    countTrue xs = (keepTrue xs).length := by
  induction xs with
  | nil => rfl
  | cons b rest ih =>
      simp only [countTrue, keepTrue, List.length_cons]
      split <;> simp [ih] <;> omega
theorem countTrue_append (xs ys : List Bool) :
    countTrue (xs ++ ys) = countTrue xs + countTrue ys := by
  induction xs with
  | nil => simp [countTrue]
  | cons b rest ih =>
      simp [countTrue, ih]
      omega
theorem keepTrue_nil : keepTrue ([] : List Bool) = [] := rfl
end CountFilter.Core
