/-! # logic_kleene_and_cnf_22
Boolean clause evaluation and Kleene 3-valued logic module #22.
-/
def parity3_22 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_22_comm_ab (a b c : Bool) : parity3_22 a b c = parity3_22 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_22_comm_bc (a b c : Bool) : parity3_22 a b c = parity3_22 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_22_flip_two (a b c : Bool) : parity3_22 (!a) (!b) c = parity3_22 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
