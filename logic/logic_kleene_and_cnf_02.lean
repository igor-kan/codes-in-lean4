/-! # logic_kleene_and_cnf_02
Boolean clause evaluation and Kleene 3-valued logic module #2.
-/
def parity3_2 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_2_comm_ab (a b c : Bool) : parity3_2 a b c = parity3_2 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_2_comm_bc (a b c : Bool) : parity3_2 a b c = parity3_2 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_2_flip_two (a b c : Bool) : parity3_2 (!a) (!b) c = parity3_2 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
