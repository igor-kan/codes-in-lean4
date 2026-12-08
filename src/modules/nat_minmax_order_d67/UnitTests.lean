namespace BoundsD67.UnitTests
structure BoundsPlan where
  lo : Nat
  hi : Nat
theorem min_le_max_ground : Nat.min 3 9 <= Nat.max 3 9 := by decide
theorem min_comm_ground : Nat.min 4 7 = Nat.min 7 4 := by decide
theorem max_comm_ground : Nat.max 4 7 = Nat.max 7 4 := by decide
end BoundsD67.UnitTests
