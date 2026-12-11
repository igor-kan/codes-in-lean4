namespace BoolXorD69.PropTests
def bxor (a b : Bool) : Bool := (a && !b) || (!a && b)
theorem self_law (a : Bool) : bxor a a = false := by
  cases a <;> rfl
theorem comm_law (a b : Bool) : bxor a b = bxor b a := by
  cases a <;> cases b <;> rfl
theorem assoc_law (a b c : Bool) : bxor (bxor a b) c = bxor a (bxor b c) := by
  cases a <;> cases b <;> cases c <;> rfl
end BoolXorD69.PropTests
