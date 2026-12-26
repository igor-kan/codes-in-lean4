/-! # pl_bool_prop_rule_10
Bool-Prop reflection and truth-table soundness module #10.
-/
def evalClause10 (a b c : Bool) : Bool := (a && b) || (!a && c)
theorem evalClause10_true (b c : Bool) : evalClause10 true b c = b := by cases b <;> cases c <;> rfl
theorem evalClause10_false (b c : Bool) : evalClause10 false b c = c := by cases b <;> cases c <;> rfl
theorem evalClause10_eq_sound (a b c : Bool) :
    evalClause10 a b c = true ↔ (a = true ∧ b = true) ∨ (a = false ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide
