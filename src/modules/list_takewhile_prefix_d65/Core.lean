namespace TakeWhile.Core
structure TakePlan where
  bound : Nat
  kept : Nat
def takeWhileNat (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then x :: takeWhileNat p xs else []
theorem takeWhileNat_length_le (p : Nat -> Bool) (xs : List Nat) :
    (takeWhileNat p xs).length <= xs.length := by
  induction xs with
  | nil => simp [takeWhileNat]
  | cons x rest ih =>
      simp only [takeWhileNat, List.length_cons]
      split <;> simp <;> omega
theorem takeWhileNat_true (xs : List Nat) :
    takeWhileNat (fun _ => true) xs = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [takeWhileNat, ih]
theorem takeWhileNat_nil (p : Nat -> Bool) : takeWhileNat p [] = [] := rfl
end TakeWhile.Core
