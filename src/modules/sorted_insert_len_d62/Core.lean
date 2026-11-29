namespace InsLen.Core
structure InsertPlan where
  value : Nat
  width : Nat
def insN (x : Nat) : List Nat -> List Nat
  | [] => [x]
  | y :: ys => if x <= y then x :: y :: ys else y :: insN x ys
theorem insN_length (x : Nat) (xs : List Nat) : (insN x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
      simp only [insN]
      split <;> simp <;> omega
theorem insN_mem_self (x : Nat) (xs : List Nat) : x ∈ insN x xs := by
  induction xs with
  | nil => simp [insN]
  | cons y ys ih =>
      simp only [insN]
      split <;> simp [*]
theorem insN_nil (x : Nat) : insN x [] = [x] := rfl
example : insN 4 [1, 2, 5] = [1, 2, 4, 5] := rfl
example : insN 0 [3, 8] = [0, 3, 8] := rfl
end InsLen.Core
