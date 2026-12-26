/-! # pl_bool_prop_rule_26
Bool-Prop reflection and truth-table soundness module #26.
-/
def impliesB26 (a b : Bool) : Bool := !a || b
theorem impliesB26_sound (a b : Bool) : impliesB26 a b = true ↔ (a = true → b = true) := by
  cases a <;> cases b <;> decide
theorem impliesB26_refl (a : Bool) : impliesB26 a a = true := by cases a <;> rfl
theorem impliesB26_trans (a b c : Bool) :
    impliesB26 a b = true → impliesB26 b c = true → impliesB26 a c = true := by
  cases a <;> cases b <;> cases c <;> decide
