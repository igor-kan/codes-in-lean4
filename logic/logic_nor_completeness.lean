/-! # logic_nor_completeness
Universal NOR gate encodings of NOT, OR, and AND.
-/
def norG (a b : Bool) : Bool := !(a || b)
def notViaNor (a : Bool) : Bool := norG a a
def orViaNor (a b : Bool) : Bool := norG (norG a b) (norG a b)
def andViaNor (a b : Bool) : Bool := norG (norG a a) (norG b b)
theorem notViaNor_eq (a : Bool) : notViaNor a = !a := by cases a <;> rfl
theorem orViaNor_eq (a b : Bool) : orViaNor a b = (a || b) := by cases a <;> cases b <;> rfl
theorem andViaNor_eq (a b : Bool) : andViaNor a b = (a && b) := by cases a <;> cases b <;> rfl
