namespace CountTrueD67.Core
structure CountPlan where
  len : Nat
  ones : Nat
def countTrue : List Bool -> Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
theorem countTrue_append (xs ys : List Bool) :
    countTrue (xs ++ ys) = countTrue xs + countTrue ys := by
  induction xs with
  | nil => simp [countTrue]
  | cons b bs ih => cases b <;> simp [countTrue, ih] <;> omega
theorem countTrue_le_length (xs : List Bool) : countTrue xs <= xs.length := by
  induction xs with
  | nil => simp [countTrue]
  | cons b bs ih => cases b <;> simp [countTrue] <;> omega
theorem countTrue_all_false (xs : List Bool) :
    countTrue (xs.map (fun _ => false)) = 0 := by
  induction xs with
  | nil => rfl
  | cons b bs ih => simp [countTrue, ih]
end CountTrueD67.Core
