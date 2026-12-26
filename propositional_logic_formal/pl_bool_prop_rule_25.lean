/-! # pl_bool_prop_rule_25
Bool-Prop reflection and truth-table soundness module #25.
-/
def evalClause25 (a b c : Bool) : Bool := (a && b) || (!a && c)
theorem evalClause25_true (b c : Bool) : evalClause25 true b c = b := by cases b <;> cases c <;> rfl
theorem evalClause25_false (b c : Bool) : evalClause25 false b c = c := by cases b <;> cases c <;> rfl
theorem evalClause25_eq_sound (a b c : Bool) :
    evalClause25 a b c = true ↔ (a = true ∧ b = true) ∨ (a = false ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide
