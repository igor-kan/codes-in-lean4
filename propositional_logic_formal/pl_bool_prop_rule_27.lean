/-! # pl_bool_prop_rule_27
Bool-Prop reflection and truth-table soundness module #27.
-/
def iffB27 (a b : Bool) : Bool := (a == b)
theorem iffB27_refl (a : Bool) : iffB27 a a = true := by cases a <;> rfl
theorem iffB27_symm (a b : Bool) : iffB27 a b = iffB27 b a := by cases a <;> cases b <;> rfl
theorem iffB27_sound (a b : Bool) : iffB27 a b = true ↔ (a = b) := by
  cases a <;> cases b <;> decide
