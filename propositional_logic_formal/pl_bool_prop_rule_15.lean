/-! # pl_bool_prop_rule_15
Bool-Prop reflection and truth-table soundness module #15.
-/
def evalClause15 (a b c : Bool) : Bool := (a && b) || (!a && c)
theorem evalClause15_true (b c : Bool) : evalClause15 true b c = b := by cases b <;> cases c <;> rfl
theorem evalClause15_false (b c : Bool) : evalClause15 false b c = c := by cases b <;> cases c <;> rfl
theorem evalClause15_eq_sound (a b c : Bool) :
    evalClause15 a b c = true ↔ (a = true ∧ b = true) ∨ (a = false ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide
