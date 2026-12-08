namespace BoundsD67.Decidability
structure BoundsPlan where
  lo : Nat
  hi : Nat
theorem bench_min : Nat.min 12 5 = 5 := by decide
theorem bench_max : Nat.max 12 5 = 12 := by decide
end BoundsD67.Decidability
