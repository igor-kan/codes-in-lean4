/-! # logic_kleene_and_cnf_18
Boolean clause evaluation and Kleene 3-valued logic module #18.
-/
def parity3_18 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_18_comm_ab (a b c : Bool) : parity3_18 a b c = parity3_18 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_18_comm_bc (a b c : Bool) : parity3_18 a b c = parity3_18 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_18_flip_two (a b c : Bool) : parity3_18 (!a) (!b) c = parity3_18 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
