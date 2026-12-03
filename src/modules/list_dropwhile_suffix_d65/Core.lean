namespace DropWhile.Core
structure DropPlan where
  bound : Nat
  kept : Nat
def dropWhileNat (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then dropWhileNat p xs else x :: xs
theorem dropWhileNat_length_le (p : Nat -> Bool) (xs : List Nat) :
    (dropWhileNat p xs).length <= xs.length := by
  induction xs with
  | nil => simp [dropWhileNat]
  | cons x rest ih =>
      simp only [dropWhileNat]
      split
      · simp only [List.length_cons]
        omega
      · simp [List.length_cons]
theorem dropWhileNat_false (xs : List Nat) :
    dropWhileNat (fun _ => false) xs = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [dropWhileNat, ih]
theorem dropWhileNat_nil (p : Nat -> Bool) : dropWhileNat p [] = [] := rfl
end DropWhile.Core
