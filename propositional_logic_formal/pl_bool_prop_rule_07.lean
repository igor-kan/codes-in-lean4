/-! # pl_bool_prop_rule_07
Bool-Prop reflection and truth-table soundness module #7.
-/
def iffB7 (a b : Bool) : Bool := (a == b)
theorem iffB7_refl (a : Bool) : iffB7 a a = true := by cases a <;> rfl
theorem iffB7_symm (a b : Bool) : iffB7 a b = iffB7 b a := by cases a <;> cases b <;> rfl
theorem iffB7_sound (a b : Bool) : iffB7 a b = true ↔ (a = b) := by
  cases a <;> cases b <;> decide
