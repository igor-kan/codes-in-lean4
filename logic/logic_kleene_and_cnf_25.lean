/-! # logic_kleene_and_cnf_25
Boolean clause evaluation and Kleene 3-valued logic module #25.
-/
def cnfPair25 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair25_resolvent (a b c : Bool) :
    cnfPair25 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair25_sat : cnfPair25 true false true = true := rfl
theorem cnfPair25_unsat : cnfPair25 false true false = false := rfl
