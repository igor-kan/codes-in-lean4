namespace DupEach.Core
structure DupPlan where
  inputLen : Nat
  outputLen : Nat
def dupEach : List Nat -> List Nat
  | [] => []
  | x :: xs => x :: x :: dupEach xs
theorem dupEach_length (xs : List Nat) :
    (dupEach xs).length = 2 * xs.length := by
  induction xs with
  | nil => rfl
  | cons x rest ih =>
      simp [dupEach, ih, Nat.mul_succ]
theorem dupEach_append (xs ys : List Nat) :
    dupEach (xs ++ ys) = dupEach xs ++ dupEach ys := by
  induction xs with
  | nil => rfl
  | cons x rest ih => simp [dupEach, ih]
theorem dupEach_nil : dupEach ([] : List Nat) = [] := rfl
end DupEach.Core
