/-! # lat_nat_minmax_14
Bounded distributive lattice identities on `Nat` using `min`/`max` (#14).
-/
/-- Absorption law: `min a (max a b) = a`. -/
theorem nat_min_max_absorb_14 (a b : Nat) : min a (max a b) = a := by omega

/-- Dual absorption law: `max a (min a b) = a`. -/
theorem nat_max_min_absorb_14 (a b : Nat) : max a (min a b) = a := by omega

/-- Distributivity of `min` over `max`. -/
theorem nat_min_max_distrib_14 (a b c : Nat) :
    min a (max b c) = max (min a b) (min a c) := by omega

/-- Distributivity of `max` over `min`. -/
theorem nat_max_min_distrib_14 (a b c : Nat) :
    max a (min b c) = min (max a b) (max a c) := by omega

/-- Order characterization: `min a b = a ↔ a ≤ b`. -/
theorem nat_min_eq_left_iff_14 (a b : Nat) : min a b = a ↔ a ≤ b := by omega
