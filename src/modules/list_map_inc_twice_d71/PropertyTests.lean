namespace ListIncD71.PropTests
def incAll : List Nat -> List Nat
  | [] => []
  | x :: xs => (x + 1) :: incAll xs
theorem length_law (xs : List Nat) : (incAll xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [incAll, ih]
theorem double_law (xs : List Nat) :
    incAll (incAll xs) = xs.map (fun x => x + 2) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [incAll, ih]
end ListIncD71.PropTests
