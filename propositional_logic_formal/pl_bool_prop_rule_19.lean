/-! # pl_bool_prop_rule_19
Bool-Prop reflection and truth-table soundness module #19.
-/
def majB19 (a b c : Bool) : Bool := (a && b) || (b && c) || (a && c)
theorem majB19_idem (a b : Bool) : majB19 a a b = a := by cases a <;> cases b <;> rfl
theorem majB19_comm_ab (a b c : Bool) : majB19 a b c = majB19 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem majB19_not_self_dual (a b c : Bool) : majB19 (!a) (!b) (!c) = !majB19 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
