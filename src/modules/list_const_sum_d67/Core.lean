namespace ConstListD67.Core
structure ConstPlan where
  n : Nat
  v : Nat
def constList : Nat -> Nat -> List Nat
  | 0, _ => []
  | n + 1, v => v :: constList n v
def sumL : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumL xs
theorem constList_length (n v : Nat) : (constList n v).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [constList, ih]
theorem constList_sum (n v : Nat) : sumL (constList n v) = n * v := by
  induction n with
  | zero => simp [constList, sumL]
  | succ n ih =>
      simp only [constList, sumL]
      rw [ih, Nat.succ_mul]
      omega
theorem constList_zero (v : Nat) : constList 0 v = [] := rfl
end ConstListD67.Core
