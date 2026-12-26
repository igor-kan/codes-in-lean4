/-! # pl_bool_prop_rule_20
Bool-Prop reflection and truth-table soundness module #20.
-/
def evalClause20 (a b c : Bool) : Bool := (a && b) || (!a && c)
theorem evalClause20_true (b c : Bool) : evalClause20 true b c = b := by cases b <;> cases c <;> rfl
theorem evalClause20_false (b c : Bool) : evalClause20 false b c = c := by cases b <;> cases c <;> rfl
theorem evalClause20_eq_sound (a b c : Bool) :
    evalClause20 a b c = true ↔ (a = true ∧ b = true) ∨ (a = false ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide
