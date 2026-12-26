/-! # logic_kleene_and_cnf_10
Boolean clause evaluation and Kleene 3-valued logic module #10.
-/
def parity3_10 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_10_comm_ab (a b c : Bool) : parity3_10 a b c = parity3_10 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_10_comm_bc (a b c : Bool) : parity3_10 a b c = parity3_10 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_10_flip_two (a b c : Bool) : parity3_10 (!a) (!b) c = parity3_10 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
