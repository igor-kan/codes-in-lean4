namespace BoolAbsorbD70.Core
structure AbsorbPlan where
  left : Bool
  right : Bool
def andAbsorb (a b : Bool) : Bool := a && (a || b)
def orAbsorb (a b : Bool) : Bool := a || (a && b)
theorem and_absorb (a b : Bool) : andAbsorb a b = a := by
  cases a <;> cases b <;> rfl
theorem or_absorb (a b : Bool) : orAbsorb a b = a := by
  cases a <;> cases b <;> rfl
theorem and_distrib_or (a b c : Bool) :
    (a && (b || c)) = ((a && b) || (a && c)) := by
  cases a <;> cases b <;> cases c <;> rfl
end BoolAbsorbD70.Core
