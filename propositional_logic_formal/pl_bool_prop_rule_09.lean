/-! # pl_bool_prop_rule_09
Bool-Prop reflection and truth-table soundness module #9.
-/
def majB9 (a b c : Bool) : Bool := (a && b) || (b && c) || (a && c)
theorem majB9_idem (a b : Bool) : majB9 a a b = a := by cases a <;> cases b <;> rfl
theorem majB9_comm_ab (a b c : Bool) : majB9 a b c = majB9 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem majB9_not_self_dual (a b c : Bool) : majB9 (!a) (!b) (!c) = !majB9 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
