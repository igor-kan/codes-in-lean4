namespace BoundsD67.Core
structure BoundsPlan where
  lo : Nat
  hi : Nat
theorem min_le_max (a b : Nat) : Nat.min a b <= Nat.max a b :=
  Nat.le_trans (Nat.min_le_left a b) (Nat.le_max_left a b)
theorem min_comm_law (a b : Nat) : Nat.min a b = Nat.min b a :=
  Nat.min_comm a b
theorem max_comm_law (a b : Nat) : Nat.max a b = Nat.max b a :=
  Nat.max_comm a b
theorem min_self_law (a : Nat) : Nat.min a a = a :=
  Nat.min_self a
end BoundsD67.Core
