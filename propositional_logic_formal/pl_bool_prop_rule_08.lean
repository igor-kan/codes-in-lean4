/-! # pl_bool_prop_rule_08
Bool-Prop reflection and truth-table soundness module #8.
-/
def xorB8 (a b : Bool) : Bool := xor a b
theorem xorB8_self (a : Bool) : xorB8 a a = false := by cases a <;> rfl
theorem xorB8_comm (a b : Bool) : xorB8 a b = xorB8 b a := by cases a <;> cases b <;> rfl
theorem xorB8_assoc (a b c : Bool) : xorB8 (xorB8 a b) c = xorB8 a (xorB8 b c) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem xorB8_involution (a b : Bool) : xorB8 (xorB8 a b) b = a := by
  cases a <;> cases b <;> rfl
