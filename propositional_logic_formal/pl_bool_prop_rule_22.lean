/-! # pl_bool_prop_rule_22
Bool-Prop reflection and truth-table soundness module #22.
-/
def iffB22 (a b : Bool) : Bool := (a == b)
theorem iffB22_refl (a : Bool) : iffB22 a a = true := by cases a <;> rfl
theorem iffB22_symm (a b : Bool) : iffB22 a b = iffB22 b a := by cases a <;> cases b <;> rfl
theorem iffB22_sound (a b : Bool) : iffB22 a b = true ↔ (a = b) := by
  cases a <;> cases b <;> decide
