/-! # logic_kleene_and_cnf_14
Boolean clause evaluation and Kleene 3-valued logic module #14.
-/
def parity3_14 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_14_comm_ab (a b c : Bool) : parity3_14 a b c = parity3_14 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_14_comm_bc (a b c : Bool) : parity3_14 a b c = parity3_14 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_14_flip_two (a b c : Bool) : parity3_14 (!a) (!b) c = parity3_14 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
