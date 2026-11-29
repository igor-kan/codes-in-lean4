namespace XorGroup.PropTests
inductive Parity where
  | even
  | odd
  deriving DecidableEq, Repr
def bxor : Bool -> Bool -> Bool
  | true, b => !b
  | false, b => b
theorem assoc_law (a b c : Bool) : bxor (bxor a b) c = bxor a (bxor b c) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem comm_law (a b : Bool) : bxor a b = bxor b a := by
  cases a <;> cases b <;> rfl
theorem involution (a : Bool) : bxor a a = false := by cases a <;> rfl
theorem neutral_left (a : Bool) : bxor false a = a := by cases a <;> rfl
end XorGroup.PropTests
