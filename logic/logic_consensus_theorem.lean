/-! # logic_consensus_theorem
Boolean consensus theorem for switching circuits.
-/
theorem consensus_dnf (a b c : Bool) :
    ((a && b) || (!a && c) || (b && c)) = ((a && b) || (!a && c)) := by
  cases a <;> cases b <;> cases c <;> rfl
theorem consensus_cnf (a b c : Bool) :
    ((a || b) && (!a || c) && (b || c)) = ((a || b) && (!a || c)) := by
  cases a <;> cases b <;> cases c <;> rfl
