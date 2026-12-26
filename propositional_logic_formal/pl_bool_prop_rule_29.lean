/-! # pl_bool_prop_rule_29
Bool-Prop reflection and truth-table soundness module #29.
-/
def majB29 (a b c : Bool) : Bool := (a && b) || (b && c) || (a && c)
theorem majB29_idem (a b : Bool) : majB29 a a b = a := by cases a <;> cases b <;> rfl
theorem majB29_comm_ab (a b c : Bool) : majB29 a b c = majB29 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem majB29_not_self_dual (a b c : Bool) : majB29 (!a) (!b) (!c) = !majB29 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
