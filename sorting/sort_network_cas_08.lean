/-! # sort_network_cas_08
Verified compare-and-swap sorting network identities module #8.
-/
def cas_8 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_8_ordered (a b : Nat) : (cas_8 a b).1 ≤ (cas_8 a b).2 := by
  dsimp [cas_8]; omega

theorem cas_8_sum_pres (a b : Nat) : (cas_8 a b).1 + (cas_8 a b).2 = a + b := by
  dsimp [cas_8]; omega

theorem cas_8_idem (a b : Nat) :
    cas_8 (cas_8 a b).1 (cas_8 a b).2 = cas_8 a b := by
  dsimp [cas_8]; ext <;> omega

theorem cas_8_comm (a b : Nat) : cas_8 a b = cas_8 b a := by
  dsimp [cas_8]; ext <;> omega

def sort3_8 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_8 a b
  let (b2, c2) := cas_8 b1 c
  let (a3, b3) := cas_8 a1 b2
  (a3, b3, c2)

theorem sort3_8_ordered (a b c : Nat) :
    let (x, y, z) := sort3_8 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_8, cas_8]; omega

theorem sort3_8_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_8 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_8, cas_8]; omega
