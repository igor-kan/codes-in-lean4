/-! # logic_kleene_and_cnf_23
Boolean clause evaluation and Kleene 3-valued logic module #23.
-/
def halfAdderSum23 (a b : Bool) : Bool := xor a b
def halfAdderCarry23 (a b : Bool) : Bool := a && b
theorem halfAdder23_spec (a b : Bool) :
    (halfAdderSum23 a b).toNat + 2 * (halfAdderCarry23 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder23_comm_sum (a b : Bool) : halfAdderSum23 a b = halfAdderSum23 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder23_comm_carry (a b : Bool) : halfAdderCarry23 a b = halfAdderCarry23 b a := by
  cases a <;> cases b <;> rfl
