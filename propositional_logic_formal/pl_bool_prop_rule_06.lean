/-! # pl_bool_prop_rule_06
Bool-Prop reflection and truth-table soundness module #6.
-/
def impliesB6 (a b : Bool) : Bool := !a || b
theorem impliesB6_sound (a b : Bool) : impliesB6 a b = true ↔ (a = true → b = true) := by
  cases a <;> cases b <;> decide
theorem impliesB6_refl (a : Bool) : impliesB6 a a = true := by cases a <;> rfl
theorem impliesB6_trans (a b c : Bool) :
    impliesB6 a b = true → impliesB6 b c = true → impliesB6 a c = true := by
  cases a <;> cases b <;> cases c <;> decide
