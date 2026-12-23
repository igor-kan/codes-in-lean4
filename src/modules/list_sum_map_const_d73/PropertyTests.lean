namespace SumMapD73.PropTests
def total : List Nat -> Nat
  | [] => 0
  | x :: xs => x + total xs
theorem map_const_law (c : Nat) (xs : List Nat) :
    total (xs.map (fun _ => c)) = c * xs.length := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
      simp [total, ih]
      rw [Nat.mul_succ, Nat.add_comm]
theorem append_law (xs ys : List Nat) :
    total (xs ++ ys) = total xs + total ys := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp [total, ih, Nat.add_assoc]
end SumMapD73.PropTests
