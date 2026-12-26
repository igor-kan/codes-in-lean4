/-! # logic_kleene_and_cnf_09
Boolean clause evaluation and Kleene 3-valued logic module #9.
-/
def cnfPair9 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair9_resolvent (a b c : Bool) :
    cnfPair9 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair9_sat : cnfPair9 true false true = true := rfl
theorem cnfPair9_unsat : cnfPair9 false true false = false := rfl
