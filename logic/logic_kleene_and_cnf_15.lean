/-! # logic_kleene_and_cnf_15
Boolean clause evaluation and Kleene 3-valued logic module #15.
-/
def halfAdderSum15 (a b : Bool) : Bool := xor a b
def halfAdderCarry15 (a b : Bool) : Bool := a && b
theorem halfAdder15_spec (a b : Bool) :
    (halfAdderSum15 a b).toNat + 2 * (halfAdderCarry15 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder15_comm_sum (a b : Bool) : halfAdderSum15 a b = halfAdderSum15 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder15_comm_carry (a b : Bool) : halfAdderCarry15 a b = halfAdderCarry15 b a := by
  cases a <;> cases b <;> rfl
