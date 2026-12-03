namespace TakeWhile.PropTests
structure TakePlan where
  bound : Nat
  kept : Nat
def takeWhileNat (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then x :: takeWhileNat p xs else []
theorem length_bound (p : Nat -> Bool) (xs : List Nat) :
    (takeWhileNat p xs).length <= xs.length := by
  induction xs with
  | nil => simp [takeWhileNat]
  | cons x rest ih =>
      simp only [takeWhileNat, List.length_cons]
      split <;> simp <;> omega
theorem all_true (xs : List Nat) :
    takeWhileNat (fun _ => true) xs = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [takeWhileNat, ih]
theorem nil_law (p : Nat -> Bool) : takeWhileNat p [] = [] := rfl
end TakeWhile.PropTests
