namespace FactPos.UnitTests
structure FactPlan where
  order : Nat
  value : Nat
def myFact : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * myFact n
theorem fact_zero : myFact 0 = 1 := rfl
theorem fact_three : myFact 3 = 6 := rfl
theorem fact_five : myFact 5 = 120 := rfl
end FactPos.UnitTests
