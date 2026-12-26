/-! # logic_kleene_and_cnf_31
Boolean clause evaluation and Kleene 3-valued logic module #31.
-/
def halfAdderSum31 (a b : Bool) : Bool := xor a b
def halfAdderCarry31 (a b : Bool) : Bool := a && b
theorem halfAdder31_spec (a b : Bool) :
    (halfAdderSum31 a b).toNat + 2 * (halfAdderCarry31 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder31_comm_sum (a b : Bool) : halfAdderSum31 a b = halfAdderSum31 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder31_comm_carry (a b : Bool) : halfAdderCarry31 a b = halfAdderCarry31 b a := by
  cases a <;> cases b <;> rfl
