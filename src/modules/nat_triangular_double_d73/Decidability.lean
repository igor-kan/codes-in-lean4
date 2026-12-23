namespace TriSumD73.Decidability
def rangeSum : Nat -> Nat
  | 0 => 0
  | n + 1 => rangeSum n + (n + 1)
theorem bench_sum : rangeSum 10 = 55 := by decide
theorem bench_double : 2 * rangeSum 10 = 110 := by decide
end TriSumD73.Decidability
