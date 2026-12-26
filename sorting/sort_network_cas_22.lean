/-! # sort_network_cas_22
Verified compare-and-swap sorting network identities module #22.
-/
def cas_22 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_22_ordered (a b : Nat) : (cas_22 a b).1 ≤ (cas_22 a b).2 := by
  dsimp [cas_22]; omega

theorem cas_22_sum_pres (a b : Nat) : (cas_22 a b).1 + (cas_22 a b).2 = a + b := by
  dsimp [cas_22]; omega

theorem cas_22_idem (a b : Nat) :
    cas_22 (cas_22 a b).1 (cas_22 a b).2 = cas_22 a b := by
  dsimp [cas_22]; ext <;> omega

theorem cas_22_comm (a b : Nat) : cas_22 a b = cas_22 b a := by
  dsimp [cas_22]; ext <;> omega

def sort3_22 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_22 a b
  let (b2, c2) := cas_22 b1 c
  let (a3, b3) := cas_22 a1 b2
  (a3, b3, c2)

theorem sort3_22_ordered (a b c : Nat) :
    let (x, y, z) := sort3_22 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_22, cas_22]; omega

theorem sort3_22_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_22 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_22, cas_22]; omega
