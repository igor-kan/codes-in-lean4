/-! # pl_bool_prop_rule_05
Bool-Prop reflection and truth-table soundness module #5.
-/
def evalClause5 (a b c : Bool) : Bool := (a && b) || (!a && c)
theorem evalClause5_true (b c : Bool) : evalClause5 true b c = b := by cases b <;> cases c <;> rfl
theorem evalClause5_false (b c : Bool) : evalClause5 false b c = c := by cases b <;> cases c <;> rfl
theorem evalClause5_eq_sound (a b c : Bool) :
    evalClause5 a b c = true ↔ (a = true ∧ b = true) ∨ (a = false ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide
