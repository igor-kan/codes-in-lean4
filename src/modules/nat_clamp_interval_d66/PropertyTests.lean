namespace MinMaxAbs.PropTests
structure ClampPlan where
  lo : Nat
  hi : Nat
  value : Nat
def clamp (lo hi x : Nat) : Nat := Nat.min hi (Nat.max lo x)
theorem within_law (lo hi x : Nat) (h : lo <= hi) :
    lo <= clamp lo hi x ∧ clamp lo hi x <= hi := by
  constructor
  · exact Nat.le_min.mpr ⟨h, Nat.le_max_left lo x⟩
  · exact Nat.min_le_left hi (Nat.max lo x)
theorem absorb_law (a b : Nat) : Nat.min a (Nat.max a b) = a := by
  exact Nat.min_eq_left (Nat.le_max_left a b)
end MinMaxAbs.PropTests
