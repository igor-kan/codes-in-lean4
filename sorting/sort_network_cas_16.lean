/-! # sort_network_cas_16
Verified compare-and-swap sorting network identities module #16.
-/
def cas_16 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_16_ordered (a b : Nat) : (cas_16 a b).1 ≤ (cas_16 a b).2 := by
  dsimp [cas_16]; omega

theorem cas_16_sum_pres (a b : Nat) : (cas_16 a b).1 + (cas_16 a b).2 = a + b := by
  dsimp [cas_16]; omega

theorem cas_16_idem (a b : Nat) :
    cas_16 (cas_16 a b).1 (cas_16 a b).2 = cas_16 a b := by
  dsimp [cas_16]; ext <;> omega

theorem cas_16_comm (a b : Nat) : cas_16 a b = cas_16 b a := by
  dsimp [cas_16]; ext <;> omega

def sort3_16 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_16 a b
  let (b2, c2) := cas_16 b1 c
  let (a3, b3) := cas_16 a1 b2
  (a3, b3, c2)

theorem sort3_16_ordered (a b c : Nat) :
    let (x, y, z) := sort3_16 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_16, cas_16]; omega

theorem sort3_16_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_16 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_16, cas_16]; omega
