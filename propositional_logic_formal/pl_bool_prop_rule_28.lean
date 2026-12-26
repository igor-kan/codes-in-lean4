/-! # pl_bool_prop_rule_28
Bool-Prop reflection and truth-table soundness module #28.
-/
def xorB28 (a b : Bool) : Bool := xor a b
theorem xorB28_self (a : Bool) : xorB28 a a = false := by cases a <;> rfl
theorem xorB28_comm (a b : Bool) : xorB28 a b = xorB28 b a := by cases a <;> cases b <;> rfl
theorem xorB28_assoc (a b c : Bool) : xorB28 (xorB28 a b) c = xorB28 a (xorB28 b c) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem xorB28_involution (a b : Bool) : xorB28 (xorB28 a b) b = a := by
  cases a <;> cases b <;> rfl
