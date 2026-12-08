namespace DoubleLinD67.Decidability
structure DoublePlan where
  n : Nat
  twice : Nat
def double (n : Nat) : Nat := n + n
theorem bench_double : double 21 = 42 := rfl
theorem bench_hundred : double 100 = 200 := rfl
end DoubleLinD67.Decidability
