namespace XorGroup.Core
inductive Parity where
  | even
  | odd
  deriving DecidableEq, Repr
def bxor : Bool -> Bool -> Bool
  | true, b => !b
  | false, b => b
theorem bxor_assoc (a b c : Bool) : bxor (bxor a b) c = bxor a (bxor b c) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem bxor_comm (a b : Bool) : bxor a b = bxor b a := by
  cases a <;> cases b <;> rfl
theorem bxor_self (a : Bool) : bxor a a = false := by cases a <;> rfl
theorem bxor_false (a : Bool) : bxor a false = a := by cases a <;> rfl
theorem bxor_true (a : Bool) : bxor a true = !a := by cases a <;> rfl
example : bxor true (bxor true true) = true := rfl
example : bxor false false = false := rfl
end XorGroup.Core
