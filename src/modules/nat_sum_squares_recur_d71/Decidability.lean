namespace SqSumD71.Decidability
def sqSum : Nat -> Nat
  | 0 => 0
  | n + 1 => sqSum n + (n + 1) * (n + 1)
theorem bench_five : sqSum 5 = 55 := rfl
theorem bench_six : sqSum 6 = 91 := rfl
end SqSumD71.Decidability
