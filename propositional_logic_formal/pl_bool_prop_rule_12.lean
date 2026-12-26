/-! # pl_bool_prop_rule_12
Bool-Prop reflection and truth-table soundness module #12.
-/
def iffB12 (a b : Bool) : Bool := (a == b)
theorem iffB12_refl (a : Bool) : iffB12 a a = true := by cases a <;> rfl
theorem iffB12_symm (a b : Bool) : iffB12 a b = iffB12 b a := by cases a <;> cases b <;> rfl
theorem iffB12_sound (a b : Bool) : iffB12 a b = true ↔ (a = b) := by
  cases a <;> cases b <;> decide
