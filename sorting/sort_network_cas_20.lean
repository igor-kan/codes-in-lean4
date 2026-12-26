/-! # sort_network_cas_20
Verified compare-and-swap sorting network identities module #20.
-/
def cas_20 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_20_ordered (a b : Nat) : (cas_20 a b).1 ≤ (cas_20 a b).2 := by
  dsimp [cas_20]; omega

theorem cas_20_sum_pres (a b : Nat) : (cas_20 a b).1 + (cas_20 a b).2 = a + b := by
  dsimp [cas_20]; omega

theorem cas_20_idem (a b : Nat) :
    cas_20 (cas_20 a b).1 (cas_20 a b).2 = cas_20 a b := by
  dsimp [cas_20]; ext <;> omega

theorem cas_20_comm (a b : Nat) : cas_20 a b = cas_20 b a := by
  dsimp [cas_20]; ext <;> omega

def sort3_20 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_20 a b
  let (b2, c2) := cas_20 b1 c
  let (a3, b3) := cas_20 a1 b2
  (a3, b3, c2)

theorem sort3_20_ordered (a b c : Nat) :
    let (x, y, z) := sort3_20 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_20, cas_20]; omega

theorem sort3_20_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_20 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_20, cas_20]; omega
