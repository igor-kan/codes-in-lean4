/-! # pl_bool_prop_rule_04
Bool-Prop reflection and truth-table soundness module #4.
-/
def majB4 (a b c : Bool) : Bool := (a && b) || (b && c) || (a && c)
theorem majB4_idem (a b : Bool) : majB4 a a b = a := by cases a <;> cases b <;> rfl
theorem majB4_comm_ab (a b c : Bool) : majB4 a b c = majB4 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem majB4_not_self_dual (a b c : Bool) : majB4 (!a) (!b) (!c) = !majB4 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
