/-! # pl_bool_prop_rule_01
Bool-Prop reflection and truth-table soundness module #1.
-/
def impliesB1 (a b : Bool) : Bool := !a || b
theorem impliesB1_sound (a b : Bool) : impliesB1 a b = true ↔ (a = true → b = true) := by
  cases a <;> cases b <;> decide
theorem impliesB1_refl (a : Bool) : impliesB1 a a = true := by cases a <;> rfl
theorem impliesB1_trans (a b c : Bool) :
    impliesB1 a b = true → impliesB1 b c = true → impliesB1 a c = true := by
  cases a <;> cases b <;> cases c <;> decide
