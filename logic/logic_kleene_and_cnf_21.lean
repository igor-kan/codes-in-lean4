/-! # logic_kleene_and_cnf_21
Boolean clause evaluation and Kleene 3-valued logic module #21.
-/
def cnfPair21 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair21_resolvent (a b c : Bool) :
    cnfPair21 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair21_sat : cnfPair21 true false true = true := rfl
theorem cnfPair21_unsat : cnfPair21 false true false = false := rfl
