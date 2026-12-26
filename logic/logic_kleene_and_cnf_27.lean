/-! # logic_kleene_and_cnf_27
Boolean clause evaluation and Kleene 3-valued logic module #27.
-/
def halfAdderSum27 (a b : Bool) : Bool := xor a b
def halfAdderCarry27 (a b : Bool) : Bool := a && b
theorem halfAdder27_spec (a b : Bool) :
    (halfAdderSum27 a b).toNat + 2 * (halfAdderCarry27 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder27_comm_sum (a b : Bool) : halfAdderSum27 a b = halfAdderSum27 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder27_comm_carry (a b : Bool) : halfAdderCarry27 a b = halfAdderCarry27 b a := by
  cases a <;> cases b <;> rfl
