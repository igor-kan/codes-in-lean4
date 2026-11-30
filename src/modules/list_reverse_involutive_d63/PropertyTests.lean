namespace RevInv.PropTests
structure RevPlan where
  length : Nat
  pivot : Nat
def revN : List Nat -> List Nat
  | [] => []
  | x :: xs => revN xs ++ [x]
theorem snoc_law (ys : List Nat) (x : Nat) : revN (ys ++ [x]) = x :: revN ys := by
  induction ys with
  | nil => rfl
  | cons y ys ih => simp [revN, ih]
theorem involution_law (xs : List Nat) : revN (revN xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [revN, snoc_law, ih]
theorem length_law (xs : List Nat) : (revN xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [revN, ih]
end RevInv.PropTests
