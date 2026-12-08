namespace BoundsD67.Types
structure BoundsPlan where
  lo : Nat
  hi : Nat
def moduleSlug : String := "nat_minmax_order_d67"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end BoundsD67.Types
