namespace BoolXorD71.PropTests
def xorB (a b : Bool) : Bool := (a && !b) || (!a && b)
theorem self_cancel (a : Bool) : xorB a a = false := by
  cases a <;> rfl
theorem right_identity (a : Bool) : xorB a false = a := by
  cases a <;> rfl
theorem left_identity (a : Bool) : xorB false a = a := by
  cases a <;> rfl
theorem comm_law (a b : Bool) : xorB a b = xorB b a := by
  cases a <;> cases b <;> rfl
end BoolXorD71.PropTests
