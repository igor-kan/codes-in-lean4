namespace FactMonoD70.UnitTests
def fact : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n
theorem fact_zero : fact 0 = 1 := rfl
theorem fact_five : fact 5 = 120 := rfl
theorem fact_six : fact 6 = 720 := rfl
end FactMonoD70.UnitTests
