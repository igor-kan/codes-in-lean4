/-! # pl_bool_prop_rule_13
Bool-Prop reflection and truth-table soundness module #13.
-/
def xorB13 (a b : Bool) : Bool := xor a b
theorem xorB13_self (a : Bool) : xorB13 a a = false := by cases a <;> rfl
theorem xorB13_comm (a b : Bool) : xorB13 a b = xorB13 b a := by cases a <;> cases b <;> rfl
theorem xorB13_assoc (a b c : Bool) : xorB13 (xorB13 a b) c = xorB13 a (xorB13 b c) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem xorB13_involution (a b : Bool) : xorB13 (xorB13 a b) b = a := by
  cases a <;> cases b <;> rfl
