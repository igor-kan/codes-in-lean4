/-! # pl_bool_prop_rule_17
Bool-Prop reflection and truth-table soundness module #17.
-/
def iffB17 (a b : Bool) : Bool := (a == b)
theorem iffB17_refl (a : Bool) : iffB17 a a = true := by cases a <;> rfl
theorem iffB17_symm (a b : Bool) : iffB17 a b = iffB17 b a := by cases a <;> cases b <;> rfl
theorem iffB17_sound (a b : Bool) : iffB17 a b = true ↔ (a = b) := by
  cases a <;> cases b <;> decide
