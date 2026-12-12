namespace BoolAbsorbD70.PropTests
theorem and_absorb (a b : Bool) : (a && (a || b)) = a := by
  cases a <;> cases b <;> rfl
theorem or_absorb (a b : Bool) : (a || (a && b)) = a := by
  cases a <;> cases b <;> rfl
theorem and_distrib_or (a b c : Bool) :
    (a && (b || c)) = ((a && b) || (a && c)) := by
  cases a <;> cases b <;> cases c <;> rfl
end BoolAbsorbD70.PropTests
