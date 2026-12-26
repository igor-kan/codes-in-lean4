/-! # logic_kleene_and_cnf_06
Boolean clause evaluation and Kleene 3-valued logic module #6.
-/
def parity3_6 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_6_comm_ab (a b c : Bool) : parity3_6 a b c = parity3_6 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_6_comm_bc (a b c : Bool) : parity3_6 a b c = parity3_6 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_6_flip_two (a b c : Bool) : parity3_6 (!a) (!b) c = parity3_6 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
