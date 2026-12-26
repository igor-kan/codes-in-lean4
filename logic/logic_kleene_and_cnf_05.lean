/-! # logic_kleene_and_cnf_05
Boolean clause evaluation and Kleene 3-valued logic module #5.
-/
def cnfPair5 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair5_resolvent (a b c : Bool) :
    cnfPair5 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair5_sat : cnfPair5 true false true = true := rfl
theorem cnfPair5_unsat : cnfPair5 false true false = false := rfl
