namespace DropWhile.PropTests
structure DropPlan where
  bound : Nat
  kept : Nat
def dropWhileNat (p : Nat -> Bool) : List Nat -> List Nat
  | [] => []
  | x :: xs => if p x then dropWhileNat p xs else x :: xs
theorem length_bound (p : Nat -> Bool) (xs : List Nat) :
    (dropWhileNat p xs).length <= xs.length := by
  induction xs with
  | nil => simp [dropWhileNat]
  | cons x rest ih =>
      simp only [dropWhileNat]
      split
      · simp only [List.length_cons]
        omega
      · simp [List.length_cons]
theorem all_false (xs : List Nat) :
    dropWhileNat (fun _ => false) xs = xs := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [dropWhileNat, ih]
theorem nil_law (p : Nat -> Bool) : dropWhileNat p [] = [] := rfl
end DropWhile.PropTests
