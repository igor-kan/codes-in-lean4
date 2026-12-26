/-! # pl_bool_prop_rule_23
Bool-Prop reflection and truth-table soundness module #23.
-/
def xorB23 (a b : Bool) : Bool := xor a b
theorem xorB23_self (a : Bool) : xorB23 a a = false := by cases a <;> rfl
theorem xorB23_comm (a b : Bool) : xorB23 a b = xorB23 b a := by cases a <;> cases b <;> rfl
theorem xorB23_assoc (a b c : Bool) : xorB23 (xorB23 a b) c = xorB23 a (xorB23 b c) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem xorB23_involution (a b : Bool) : xorB23 (xorB23 a b) b = a := by
  cases a <;> cases b <;> rfl
