/-! # sort_network_cas_14
Verified compare-and-swap sorting network identities module #14.
-/
def cas_14 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_14_ordered (a b : Nat) : (cas_14 a b).1 ≤ (cas_14 a b).2 := by
  dsimp [cas_14]; omega

theorem cas_14_sum_pres (a b : Nat) : (cas_14 a b).1 + (cas_14 a b).2 = a + b := by
  dsimp [cas_14]; omega

theorem cas_14_idem (a b : Nat) :
    cas_14 (cas_14 a b).1 (cas_14 a b).2 = cas_14 a b := by
  dsimp [cas_14]; ext <;> omega

theorem cas_14_comm (a b : Nat) : cas_14 a b = cas_14 b a := by
  dsimp [cas_14]; ext <;> omega

def sort3_14 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_14 a b
  let (b2, c2) := cas_14 b1 c
  let (a3, b3) := cas_14 a1 b2
  (a3, b3, c2)

theorem sort3_14_ordered (a b c : Nat) :
    let (x, y, z) := sort3_14 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_14, cas_14]; omega

theorem sort3_14_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_14 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_14, cas_14]; omega
