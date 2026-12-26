/-! # logic_kleene_and_cnf_01
Boolean clause evaluation and Kleene 3-valued logic module #1.
-/
def cnfPair1 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair1_resolvent (a b c : Bool) :
    cnfPair1 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair1_sat : cnfPair1 true false true = true := rfl
theorem cnfPair1_unsat : cnfPair1 false true false = false := rfl
