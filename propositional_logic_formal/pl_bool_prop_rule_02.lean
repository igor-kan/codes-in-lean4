/-! # pl_bool_prop_rule_02
Bool-Prop reflection and truth-table soundness module #2.
-/
def iffB2 (a b : Bool) : Bool := (a == b)
theorem iffB2_refl (a : Bool) : iffB2 a a = true := by cases a <;> rfl
theorem iffB2_symm (a b : Bool) : iffB2 a b = iffB2 b a := by cases a <;> cases b <;> rfl
theorem iffB2_sound (a b : Bool) : iffB2 a b = true ↔ (a = b) := by
  cases a <;> cases b <;> decide
