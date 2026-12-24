namespace NatLat24.Types
def natMax (a b : Nat) : Nat := if a <= b then b else a
def natMin (a b : Nat) : Nat := if a <= b then a else b
def moduleSlug : String := "nat_max_min_d1224"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end NatLat24.Types
