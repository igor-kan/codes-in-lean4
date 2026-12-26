/-! # logic_kleene_and_cnf_29
Boolean clause evaluation and Kleene 3-valued logic module #29.
-/
def cnfPair29 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair29_resolvent (a b c : Bool) :
    cnfPair29 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair29_sat : cnfPair29 true false true = true := rfl
theorem cnfPair29_unsat : cnfPair29 false true false = false := rfl
