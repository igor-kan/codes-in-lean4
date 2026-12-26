/-! # logic_kleene_and_cnf_26
Boolean clause evaluation and Kleene 3-valued logic module #26.
-/
def parity3_26 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_26_comm_ab (a b c : Bool) : parity3_26 a b c = parity3_26 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_26_comm_bc (a b c : Bool) : parity3_26 a b c = parity3_26 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_26_flip_two (a b c : Bool) : parity3_26 (!a) (!b) c = parity3_26 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
