namespace NatLat24.Core
def natMax (a b : Nat) : Nat := if a <= b then b else a
def natMin (a b : Nat) : Nat := if a <= b then a else b
theorem natMax_comm (a b : Nat) : natMax a b = natMax b a := by
  by_cases h1 : a <= b <;> by_cases h2 : b <= a <;> simp [natMax, h1, h2] <;> omega
theorem natMin_comm (a b : Nat) : natMin a b = natMin b a := by
  by_cases h1 : a <= b <;> by_cases h2 : b <= a <;> simp [natMin, h1, h2] <;> omega
theorem absorb_max_min (a b : Nat) : natMax a (natMin a b) = a := by
  by_cases h : a <= b <;> simp [natMax, natMin, h]
end NatLat24.Core
