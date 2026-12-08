namespace MinMaxAbs.Decidability
structure ClampPlan where
  lo : Nat
  hi : Nat
  value : Nat
def clamp (lo hi x : Nat) : Nat := Nat.min hi (Nat.max lo x)
theorem bench_high : clamp 0 100 150 = 100 := rfl
theorem bench_low : clamp 0 100 50 = 50 := rfl
end MinMaxAbs.Decidability
