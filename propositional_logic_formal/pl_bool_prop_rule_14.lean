/-! # pl_bool_prop_rule_14
Bool-Prop reflection and truth-table soundness module #14.
-/
def majB14 (a b c : Bool) : Bool := (a && b) || (b && c) || (a && c)
theorem majB14_idem (a b : Bool) : majB14 a a b = a := by cases a <;> cases b <;> rfl
theorem majB14_comm_ab (a b c : Bool) : majB14 a b c = majB14 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem majB14_not_self_dual (a b c : Bool) : majB14 (!a) (!b) (!c) = !majB14 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
