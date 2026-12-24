namespace BoolXor24.Core
def xorOp (a b : Bool) : Bool := (a && !b) || (!a && b)
theorem xor_self (a : Bool) : xorOp a a = false := by cases a <;> rfl
theorem xor_comm (a b : Bool) : xorOp a b = xorOp b a := by cases a <;> cases b <;> rfl
theorem xor_cancel (a b : Bool) : xorOp (xorOp a b) b = a := by cases a <;> cases b <;> rfl
theorem xor_assoc (a b c : Bool) : xorOp (xorOp a b) c = xorOp a (xorOp b c) := by
  cases a <;> cases b <;> cases c <;> rfl
end BoolXor24.Core
