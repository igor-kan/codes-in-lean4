namespace FiltConstD73.Core
def filterN (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then x :: filterN p xs else filterN p xs
theorem filterN_true (xs : List Nat) :
    filterN (fun _ => true) xs = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [filterN, ih]
theorem filterN_false (xs : List Nat) :
    filterN (fun _ => false) xs = [] := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [filterN, ih]
theorem filterN_append (p : Nat -> Bool) (xs ys : List Nat) :
    filterN p (xs ++ ys) = filterN p xs ++ filterN p ys := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      by_cases h : p x = true
      · simp [filterN, h, ih]
      · simp [filterN, h, ih]
end FiltConstD73.Core
