/-! # logic_kleene_and_cnf_03
Boolean clause evaluation and Kleene 3-valued logic module #3.
-/
def halfAdderSum3 (a b : Bool) : Bool := xor a b
def halfAdderCarry3 (a b : Bool) : Bool := a && b
theorem halfAdder3_spec (a b : Bool) :
    (halfAdderSum3 a b).toNat + 2 * (halfAdderCarry3 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder3_comm_sum (a b : Bool) : halfAdderSum3 a b = halfAdderSum3 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder3_comm_carry (a b : Bool) : halfAdderCarry3 a b = halfAdderCarry3 b a := by
  cases a <;> cases b <;> rfl
