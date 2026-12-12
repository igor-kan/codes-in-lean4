namespace FactMonoD70.Decidability
def fact : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n
theorem bench_fact_seven : fact 7 = 5040 := rfl
theorem bench_fact_eight : fact 8 = 40320 := rfl
end FactMonoD70.Decidability
