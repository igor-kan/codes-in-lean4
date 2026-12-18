namespace ListIncD71.Core
structure IncPlan where
  count : Nat
def incAll : List Nat -> List Nat
  | [] => []
  | x :: xs => (x + 1) :: incAll xs
theorem incAll_length (xs : List Nat) : (incAll xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [incAll, ih]
theorem incAll_twice (xs : List Nat) :
    incAll (incAll xs) = xs.map (fun x => x + 2) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [incAll, ih]
end ListIncD71.Core
