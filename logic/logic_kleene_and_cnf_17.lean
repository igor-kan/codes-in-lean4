/-! # logic_kleene_and_cnf_17
Boolean clause evaluation and Kleene 3-valued logic module #17.
-/
def cnfPair17 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair17_resolvent (a b c : Bool) :
    cnfPair17 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair17_sat : cnfPair17 true false true = true := rfl
theorem cnfPair17_unsat : cnfPair17 false true false = false := rfl
