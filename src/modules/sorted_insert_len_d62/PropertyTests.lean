namespace InsLen.PropTests
structure InsertPlan where
  value : Nat
  width : Nat
def insN (x : Nat) : List Nat -> List Nat
  | [] => [x]
  | y :: ys => if x <= y then x :: y :: ys else y :: insN x ys
theorem length_grows (x : Nat) (xs : List Nat) : (insN x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
      simp only [insN]
      split <;> simp <;> omega
theorem self_member (x : Nat) (xs : List Nat) : x ∈ insN x xs := by
  induction xs with
  | nil => simp [insN]
  | cons y ys ih =>
      simp only [insN]
      split <;> simp [*]
end InsLen.PropTests
