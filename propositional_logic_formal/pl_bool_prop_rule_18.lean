/-! # pl_bool_prop_rule_18
Bool-Prop reflection and truth-table soundness module #18.
-/
def xorB18 (a b : Bool) : Bool := xor a b
theorem xorB18_self (a : Bool) : xorB18 a a = false := by cases a <;> rfl
theorem xorB18_comm (a b : Bool) : xorB18 a b = xorB18 b a := by cases a <;> cases b <;> rfl
theorem xorB18_assoc (a b c : Bool) : xorB18 (xorB18 a b) c = xorB18 a (xorB18 b c) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem xorB18_involution (a b : Bool) : xorB18 (xorB18 a b) b = a := by
  cases a <;> cases b <;> rfl
