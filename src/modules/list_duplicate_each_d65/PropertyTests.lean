namespace DupEach.PropTests
structure DupPlan where
  inputLen : Nat
  outputLen : Nat
def dupEach : List Nat -> List Nat
  | [] => []
  | x :: xs => x :: x :: dupEach xs
theorem length_law (xs : List Nat) :
    (dupEach xs).length = 2 * xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
      simp [dupEach, ih, Nat.mul_succ]
theorem append_law (xs ys : List Nat) :
    dupEach (xs ++ ys) = dupEach xs ++ dupEach ys := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [dupEach, ih]
theorem nil_law : dupEach ([] : List Nat) = [] := rfl
end DupEach.PropTests
