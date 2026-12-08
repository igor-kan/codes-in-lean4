namespace BoundsD67.PropTests
structure BoundsPlan where
  lo : Nat
  hi : Nat
theorem order_law (a b : Nat) : Nat.min a b <= Nat.max a b :=
  Nat.le_trans (Nat.min_le_left a b) (Nat.le_max_left a b)
theorem comm_law (a b : Nat) : Nat.min a b = Nat.min b a :=
  Nat.min_comm a b
theorem dual_comm_law (a b : Nat) : Nat.max a b = Nat.max b a :=
  Nat.max_comm a b
end BoundsD67.PropTests
