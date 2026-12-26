/-! # logic_kleene_and_cnf_11
Boolean clause evaluation and Kleene 3-valued logic module #11.
-/
def halfAdderSum11 (a b : Bool) : Bool := xor a b
def halfAdderCarry11 (a b : Bool) : Bool := a && b
theorem halfAdder11_spec (a b : Bool) :
    (halfAdderSum11 a b).toNat + 2 * (halfAdderCarry11 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder11_comm_sum (a b : Bool) : halfAdderSum11 a b = halfAdderSum11 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder11_comm_carry (a b : Bool) : halfAdderCarry11 a b = halfAdderCarry11 b a := by
  cases a <;> cases b <;> rfl
