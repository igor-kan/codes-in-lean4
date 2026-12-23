namespace CountPartD73.PropTests
def countP (p : Nat -> Bool) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countP p xs
theorem partition_law (p : Nat -> Bool) (xs : List Nat) :
    countP p xs + countP (fun x => !p x) xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      cases hx : p x with
      | true => simp [countP, hx, ih]; omega
      | false => simp [countP, hx, ih]; omega
theorem append_law (p : Nat -> Bool) (xs ys : List Nat) :
    countP p (xs ++ ys) = countP p xs + countP p ys := by
  induction xs with
  | nil => simp [countP]
  | cons x xs ih => simp [countP, ih, Nat.add_assoc]
end CountPartD73.PropTests
