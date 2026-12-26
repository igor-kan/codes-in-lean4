/-! # pl_bool_prop_rule_16
Bool-Prop reflection and truth-table soundness module #16.
-/
def impliesB16 (a b : Bool) : Bool := !a || b
theorem impliesB16_sound (a b : Bool) : impliesB16 a b = true ↔ (a = true → b = true) := by
  cases a <;> cases b <;> decide
theorem impliesB16_refl (a : Bool) : impliesB16 a a = true := by cases a <;> rfl
theorem impliesB16_trans (a b c : Bool) :
    impliesB16 a b = true → impliesB16 b c = true → impliesB16 a c = true := by
  cases a <;> cases b <;> cases c <;> decide
