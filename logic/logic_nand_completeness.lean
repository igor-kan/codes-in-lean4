/-! # logic_nand_completeness
Universal NAND gate encodings of NOT, AND, and OR.
-/
def nandG (a b : Bool) : Bool := !(a && b)
def notViaNand (a : Bool) : Bool := nandG a a
def andViaNand (a b : Bool) : Bool := nandG (nandG a b) (nandG a b)
def orViaNand (a b : Bool) : Bool := nandG (nandG a a) (nandG b b)
theorem notViaNand_eq (a : Bool) : notViaNand a = !a := by cases a <;> rfl
theorem andViaNand_eq (a b : Bool) : andViaNand a b = (a && b) := by cases a <;> cases b <;> rfl
theorem orViaNand_eq (a b : Bool) : orViaNand a b = (a || b) := by cases a <;> cases b <;> rfl
