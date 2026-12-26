/-! # pl_bool_prop_rule_03
Bool-Prop reflection and truth-table soundness module #3.
-/
def xorB3 (a b : Bool) : Bool := xor a b
theorem xorB3_self (a : Bool) : xorB3 a a = false := by cases a <;> rfl
theorem xorB3_comm (a b : Bool) : xorB3 a b = xorB3 b a := by cases a <;> cases b <;> rfl
theorem xorB3_assoc (a b c : Bool) : xorB3 (xorB3 a b) c = xorB3 a (xorB3 b c) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem xorB3_involution (a b : Bool) : xorB3 (xorB3 a b) b = a := by
  cases a <;> cases b <;> rfl
