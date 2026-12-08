namespace ParityMod.UnitTests
structure ParityPlan where
  residue : Nat
  quotient : Nat
def parityClass (n : Nat) : Nat := n % 2
theorem even_ground : parityClass 6 = 0 := rfl
theorem odd_ground : parityClass 7 = 1 := rfl
theorem zero_ground : parityClass 0 = 0 := rfl
end ParityMod.UnitTests
