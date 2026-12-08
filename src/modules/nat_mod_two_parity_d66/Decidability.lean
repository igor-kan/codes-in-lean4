namespace ParityMod.Decidability
structure ParityPlan where
  residue : Nat
  quotient : Nat
def parityClass (n : Nat) : Nat := n % 2
theorem bench_even : parityClass 10 = 0 := rfl
theorem bench_odd : parityClass 11 = 1 := rfl
end ParityMod.Decidability
