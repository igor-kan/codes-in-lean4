/-! # sort_network_cas_07
Verified compare-and-swap sorting network identities module #7.
-/
def cas_7 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_7_ordered (a b : Nat) : (cas_7 a b).1 ≤ (cas_7 a b).2 := by
  dsimp [cas_7]; omega

theorem cas_7_sum_pres (a b : Nat) : (cas_7 a b).1 + (cas_7 a b).2 = a + b := by
  dsimp [cas_7]; omega

theorem cas_7_idem (a b : Nat) :
    cas_7 (cas_7 a b).1 (cas_7 a b).2 = cas_7 a b := by
  dsimp [cas_7]; ext <;> omega

theorem cas_7_comm (a b : Nat) : cas_7 a b = cas_7 b a := by
  dsimp [cas_7]; ext <;> omega

def sort3_7 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_7 a b
  let (b2, c2) := cas_7 b1 c
  let (a3, b3) := cas_7 a1 b2
  (a3, b3, c2)

theorem sort3_7_ordered (a b c : Nat) :
    let (x, y, z) := sort3_7 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_7, cas_7]; omega

theorem sort3_7_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_7 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_7, cas_7]; omega
