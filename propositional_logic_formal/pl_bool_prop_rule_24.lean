/-! # pl_bool_prop_rule_24
Bool-Prop reflection and truth-table soundness module #24.
-/
def majB24 (a b c : Bool) : Bool := (a && b) || (b && c) || (a && c)
theorem majB24_idem (a b : Bool) : majB24 a a b = a := by cases a <;> cases b <;> rfl
theorem majB24_comm_ab (a b c : Bool) : majB24 a b c = majB24 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem majB24_not_self_dual (a b c : Bool) : majB24 (!a) (!b) (!c) = !majB24 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
