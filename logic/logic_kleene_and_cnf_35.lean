/-! # logic_kleene_and_cnf_35
Boolean clause evaluation and Kleene 3-valued logic module #35.
-/
def halfAdderSum35 (a b : Bool) : Bool := xor a b
def halfAdderCarry35 (a b : Bool) : Bool := a && b
theorem halfAdder35_spec (a b : Bool) :
    (halfAdderSum35 a b).toNat + 2 * (halfAdderCarry35 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder35_comm_sum (a b : Bool) : halfAdderSum35 a b = halfAdderSum35 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder35_comm_carry (a b : Bool) : halfAdderCarry35 a b = halfAdderCarry35 b a := by
  cases a <;> cases b <;> rfl
