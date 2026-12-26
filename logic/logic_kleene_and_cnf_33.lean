/-! # logic_kleene_and_cnf_33
Boolean clause evaluation and Kleene 3-valued logic module #33.
-/
def cnfPair33 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair33_resolvent (a b c : Bool) :
    cnfPair33 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair33_sat : cnfPair33 true false true = true := rfl
theorem cnfPair33_unsat : cnfPair33 false true false = false := rfl
