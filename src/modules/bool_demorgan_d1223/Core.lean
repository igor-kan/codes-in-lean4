namespace BoolDM.Core
def nandOp (a b : Bool) : Bool := !(a && b)
def norOp (a b : Bool) : Bool := !(a || b)
theorem demorgan_and (a b : Bool) : nandOp a b = (!a || !b) := by cases a <;> cases b <;> rfl
theorem demorgan_or (a b : Bool) : norOp a b = (!a && !b) := by cases a <;> cases b <;> rfl
theorem bool_distrib (a b c : Bool) : (a && (b || c)) = ((a && b) || (a && c)) := by
  cases a <;> cases b <;> cases c <;> rfl
end BoolDM.Core
