/-! # pl_bool_prop_rule_11
Bool-Prop reflection and truth-table soundness module #11.
-/
def impliesB11 (a b : Bool) : Bool := !a || b
theorem impliesB11_sound (a b : Bool) : impliesB11 a b = true ↔ (a = true → b = true) := by
  cases a <;> cases b <;> decide
theorem impliesB11_refl (a : Bool) : impliesB11 a a = true := by cases a <;> rfl
theorem impliesB11_trans (a b c : Bool) :
    impliesB11 a b = true → impliesB11 b c = true → impliesB11 a c = true := by
  cases a <;> cases b <;> cases c <;> decide
