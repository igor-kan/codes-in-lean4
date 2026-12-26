/-! # pl_bool_prop_rule_21
Bool-Prop reflection and truth-table soundness module #21.
-/
def impliesB21 (a b : Bool) : Bool := !a || b
theorem impliesB21_sound (a b : Bool) : impliesB21 a b = true ↔ (a = true → b = true) := by
  cases a <;> cases b <;> decide
theorem impliesB21_refl (a : Bool) : impliesB21 a a = true := by cases a <;> rfl
theorem impliesB21_trans (a b c : Bool) :
    impliesB21 a b = true → impliesB21 b c = true → impliesB21 a c = true := by
  cases a <;> cases b <;> cases c <;> decide
