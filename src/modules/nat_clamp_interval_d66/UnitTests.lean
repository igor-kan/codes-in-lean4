namespace MinMaxAbs.UnitTests
structure ClampPlan where
  lo : Nat
  hi : Nat
  value : Nat
def clamp (lo hi x : Nat) : Nat := Nat.min hi (Nat.max lo x)
theorem clamp_high : clamp 0 10 15 = 10 := rfl
theorem clamp_mid : clamp 0 10 5 = 5 := rfl
theorem clamp_low : clamp 0 10 0 = 0 := rfl
end MinMaxAbs.UnitTests
