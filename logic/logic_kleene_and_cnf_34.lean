/-! # logic_kleene_and_cnf_34
Boolean clause evaluation and Kleene 3-valued logic module #34.
-/
def parity3_34 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_34_comm_ab (a b c : Bool) : parity3_34 a b c = parity3_34 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_34_comm_bc (a b c : Bool) : parity3_34 a b c = parity3_34 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_34_flip_two (a b c : Bool) : parity3_34 (!a) (!b) c = parity3_34 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
