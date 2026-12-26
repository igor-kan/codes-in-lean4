/-! # logic_kleene_and_cnf_37
Boolean clause evaluation and Kleene 3-valued logic module #37.
-/
def cnfPair37 (a b c : Bool) : Bool := (a || b) && (!b || c)
theorem cnfPair37_resolvent (a b c : Bool) :
    cnfPair37 a b c = true → (a || c) = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem cnfPair37_sat : cnfPair37 true false true = true := rfl
theorem cnfPair37_unsat : cnfPair37 false true false = false := rfl
