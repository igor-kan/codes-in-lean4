/-! # logic_kleene_and_cnf_19
Boolean clause evaluation and Kleene 3-valued logic module #19.
-/
def halfAdderSum19 (a b : Bool) : Bool := xor a b
def halfAdderCarry19 (a b : Bool) : Bool := a && b
theorem halfAdder19_spec (a b : Bool) :
    (halfAdderSum19 a b).toNat + 2 * (halfAdderCarry19 a b).toNat = a.toNat + b.toNat := by
  cases a <;> cases b <;> decide
theorem halfAdder19_comm_sum (a b : Bool) : halfAdderSum19 a b = halfAdderSum19 b a := by
  cases a <;> cases b <;> rfl
theorem halfAdder19_comm_carry (a b : Bool) : halfAdderCarry19 a b = halfAdderCarry19 b a := by
  cases a <;> cases b <;> rfl
