namespace SumMapD73.Core
def total : List Nat -> Nat
  | [] => 0
  | x :: xs => x + total xs
theorem total_map_const (c : Nat) (xs : List Nat) :
    total (xs.map (fun _ => c)) = c * xs.length := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
      simp [total, ih]
      rw [Nat.mul_succ, Nat.add_comm]
theorem total_append (xs ys : List Nat) :
    total (xs ++ ys) = total xs + total ys := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp [total, ih, Nat.add_assoc]
end SumMapD73.Core
