namespace FiltConstD73.PropTests
def filterN (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then x :: filterN p xs else filterN p xs
theorem true_law (xs : List Nat) :
    filterN (fun _ => true) xs = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [filterN, ih]
theorem false_law (xs : List Nat) :
    filterN (fun _ => false) xs = [] := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [filterN, ih]
theorem append_law (p : Nat -> Bool) (xs ys : List Nat) :
    filterN p (xs ++ ys) = filterN p xs ++ filterN p ys := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      by_cases h : p x = true
      · simp [filterN, h, ih]
      · simp [filterN, h, ih]
end FiltConstD73.PropTests
