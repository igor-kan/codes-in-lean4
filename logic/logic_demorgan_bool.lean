/-! # logic_demorgan_bool
Boolean De Morgan laws and duality.
-/
theorem bool_dm_and (a b : Bool) : !(a && b) = (!a || !b) := by cases a <;> cases b <;> rfl
theorem bool_dm_or (a b : Bool) : !(a || b) = (!a && !b) := by cases a <;> cases b <;> rfl
theorem bool_not_not (a : Bool) : !(!a) = a := by cases a <;> rfl
theorem bool_dual_distrib (a b c : Bool) :
    (a || (b && c)) = ((a || b) && (a || c)) := by cases a <;> cases b <;> cases c <;> rfl
