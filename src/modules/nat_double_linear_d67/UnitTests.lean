namespace DoubleLinD67.UnitTests
structure DoublePlan where
  n : Nat
  twice : Nat
def double (n : Nat) : Nat := n + n
theorem double_ground : double 5 = 10 := rfl
theorem double_zero : double 0 = 0 := rfl
theorem double_one : double 1 = 2 := rfl
end DoubleLinD67.UnitTests
