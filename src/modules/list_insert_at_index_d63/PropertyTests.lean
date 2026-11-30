namespace InsAt.PropTests
structure InsertAtPlan where
  index : Nat
  value : Nat
def insertAt (n x : Nat) : List Nat -> List Nat
  | [] => [x]
  | y :: ys =>
      match n with
      | 0 => x :: y :: ys
      | k + 1 => y :: insertAt k x ys
theorem length_law (n x : Nat) (xs : List Nat) :
    (insertAt n x xs).length = xs.length + 1 := by
  induction xs generalizing n with
  | nil => cases n <;> rfl
  | cons y ys ih =>
      cases n with
      | zero => rfl
      | succ k => simp [insertAt, ih k]
theorem membership_law (n x : Nat) (xs : List Nat) : x ∈ insertAt n x xs := by
  induction xs generalizing n with
  | nil => simp [insertAt]
  | cons y ys ih =>
      cases n with
      | zero => simp [insertAt]
      | succ k => simp [insertAt, ih k]
theorem zero_head_law (x : Nat) (xs : List Nat) : insertAt 0 x xs = x :: xs := by
  cases xs <;> rfl
end InsAt.PropTests
