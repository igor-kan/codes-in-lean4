/-! # pl_bool_prop_rule_30
Bool-Prop reflection and truth-table soundness module #30.
-/
def evalClause30 (a b c : Bool) : Bool := (a && b) || (!a && c)
theorem evalClause30_true (b c : Bool) : evalClause30 true b c = b := by cases b <;> cases c <;> rfl
theorem evalClause30_false (b c : Bool) : evalClause30 false b c = c := by cases b <;> cases c <;> rfl
theorem evalClause30_eq_sound (a b c : Bool) :
    evalClause30 a b c = true ↔ (a = true ∧ b = true) ∨ (a = false ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide
