/-! # logic_kleene_and_cnf_38
Boolean clause evaluation and Kleene 3-valued logic module #38.
-/
def parity3_38 (a b c : Bool) : Bool := xor (xor a b) c
theorem parity3_38_comm_ab (a b c : Bool) : parity3_38 a b c = parity3_38 b a c := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_38_comm_bc (a b c : Bool) : parity3_38 a b c = parity3_38 a c b := by
  cases a <;> cases b <;> cases c <;> rfl
theorem parity3_38_flip_two (a b c : Bool) : parity3_38 (!a) (!b) c = parity3_38 a b c := by
  cases a <;> cases b <;> cases c <;> rfl
