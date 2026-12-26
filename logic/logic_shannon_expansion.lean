/-! # logic_shannon_expansion
Shannon expansion for 2-variable and 3-variable Boolean functions.
-/
theorem shannon_expand_2 (f : Bool → Bool → Bool) (a b : Bool) :
    f a b = ((a && f true b) || (!a && f false b)) := by
  cases a <;> cases b <;> simp
theorem shannon_expand_1 (f : Bool → Bool) (a : Bool) :
    f a = ((a && f true) || (!a && f false)) := by
  cases a <;> simp
