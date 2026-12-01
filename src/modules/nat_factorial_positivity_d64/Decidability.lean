namespace FactPos.Decidability
structure FactPlan where
  order : Nat
  value : Nat
def myFact : Nat -> Nat
  | 0 => 1
  | n + 1 => (n + 1) * myFact n
def benchInput : Nat := myFact 6
theorem bench_six : myFact 6 = 720 := rfl
theorem bench_pos : 0 < benchInput := by decide
end FactPos.Decidability
