namespace PowTwoGrow.Decidability
structure PowPlan where
  exponent : Nat
  value : Nat
def benchPow : Nat := 2 ^ 12
theorem bench_val : benchPow = 4096 := rfl
theorem bench_pos : 0 < benchPow := by decide
end PowTwoGrow.Decidability
