namespace CountAppendD69.Core
structure CountPlan where
  needle : Nat
  hits : Nat
def countN (a : Nat) : List Nat -> Nat
  | [] => 0
  | x :: xs => (if x = a then 1 else 0) + countN a xs
theorem countN_nil (a : Nat) : countN a [] = 0 := rfl
theorem countN_cons (a x : Nat) (xs : List Nat) :
    countN a (x :: xs) = (if x = a then 1 else 0) + countN a xs := rfl
theorem countN_append (a : Nat) (xs ys : List Nat) :
    countN a (xs ++ ys) = countN a xs + countN a ys := by
  induction xs with
  | nil => simp [countN]
  | cons x xs ih =>
      by_cases h : x = a <;> simp [countN, h, ih] <;> omega
end CountAppendD69.Core
