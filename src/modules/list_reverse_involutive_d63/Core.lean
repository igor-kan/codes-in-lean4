namespace RevInv.Core
structure RevPlan where
  length : Nat
  pivot : Nat
def revN : List Nat -> List Nat
  | [] => []
  | x :: xs => revN xs ++ [x]
theorem revN_snoc (ys : List Nat) (x : Nat) : revN (ys ++ [x]) = x :: revN ys := by
  induction ys with
  | nil => rfl
  | cons y ys ih => simp [revN, ih]
theorem revN_revN (xs : List Nat) : revN (revN xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [revN, revN_snoc, ih]
theorem revN_length (xs : List Nat) : (revN xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [revN, ih]
example : revN [1, 2, 3] = [3, 2, 1] := rfl
example : revN (revN [4, 5, 6]) = [4, 5, 6] := rfl
end RevInv.Core
