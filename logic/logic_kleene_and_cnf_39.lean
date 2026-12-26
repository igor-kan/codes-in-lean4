/-! # logic_kleene_and_cnf_39
Boolean clause evaluation and Kleene 3-valued logic module #39.
-/
def halfAdderSum39 (a b : Bool) : Bool := xor a b
def halfAdderCarry39 (a b : Bool) : Bool := a && b
theorem halfAdder39_spec (a b : Bool) :
    (halfAdderSum39 a b).toNat + 2 * (halfAdderCarry39 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder39_comm_sum (a b : Bool) : halfAdderSum39 a b = halfAdderSum39 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder39_comm_carry (a b : Bool) : halfAdderCarry39 a b = halfAdderCarry39 b a := by
  cases a <;> cases b <;> rfl
