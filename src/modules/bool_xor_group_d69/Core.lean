namespace BoolXorD69.Core
structure XorPlan where
  left : Bool
  right : Bool
def bxor (a b : Bool) : Bool := (a && !b) || (!a && b)
theorem bxor_self (a : Bool) : bxor a a = false := by
  cases a <;> rfl
theorem bxor_comm (a b : Bool) : bxor a b = bxor b a := by
  cases a <;> cases b <;> rfl
theorem bxor_assoc (a b c : Bool) :
    bxor (bxor a b) c = bxor a (bxor b c) := by
  cases a <;> cases b <;> cases c <;> rfl
end BoolXorD69.Core
