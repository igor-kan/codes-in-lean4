namespace BoolXorD71.Core
structure XorPlan where
  left : Bool
  right : Bool
def xorB (a b : Bool) : Bool := (a && !b) || (!a && b)
theorem xor_self (a : Bool) : xorB a a = false := by
  cases a <;> rfl
theorem xor_false_right (a : Bool) : xorB a false = a := by
  cases a <;> rfl
theorem xor_false_left (a : Bool) : xorB false a = a := by
  cases a <;> rfl
theorem xor_comm (a b : Bool) : xorB a b = xorB b a := by
  cases a <;> cases b <;> rfl
end BoolXorD71.Core
