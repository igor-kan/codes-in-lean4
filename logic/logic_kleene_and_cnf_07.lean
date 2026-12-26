/-! # logic_kleene_and_cnf_07
Boolean clause evaluation and Kleene 3-valued logic module #7.
-/
def halfAdderSum7 (a b : Bool) : Bool := xor a b
def halfAdderCarry7 (a b : Bool) : Bool := a && b
theorem halfAdder7_spec (a b : Bool) :
    (halfAdderSum7 a b).toNat + 2 * (halfAdderCarry7 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder7_comm_sum (a b : Bool) : halfAdderSum7 a b = halfAdderSum7 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder7_comm_carry (a b : Bool) : halfAdderCarry7 a b = halfAdderCarry7 b a := by
  cases a <;> cases b <;> rfl
