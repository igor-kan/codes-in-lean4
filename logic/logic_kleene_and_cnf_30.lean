/-! # logic_kleene_and_cnf_30
Boolean clause evaluation and Kleene 3-valued logic module #30.
-/
def parity3_30 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_30_comm_ab (a b c : Bool) : parity3_30 a b c = parity3_30 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_30_comm_bc (a b c : Bool) : parity3_30 a b c = parity3_30 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_30_flip_two (a b c : Bool) : parity3_30 (!a) (!b) c = parity3_30 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
