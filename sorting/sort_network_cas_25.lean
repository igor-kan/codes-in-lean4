/-! # sort_network_cas_25
Verified compare-and-swap sorting network identities module #25.
-/
def cas_25 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_25_ordered (a b : Nat) : (cas_25 a b).1 ≤ (cas_25 a b).2 := by
  dsimp [cas_25]; omega

theorem cas_25_sum_pres (a b : Nat) : (cas_25 a b).1 + (cas_25 a b).2 = a + b := by
  dsimp [cas_25]; omega

theorem cas_25_idem (a b : Nat) :
    cas_25 (cas_25 a b).1 (cas_25 a b).2 = cas_25 a b := by
  dsimp [cas_25]; ext <;> omega

theorem cas_25_comm (a b : Nat) : cas_25 a b = cas_25 b a := by
  dsimp [cas_25]; ext <;> omega

def sort3_25 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_25 a b
  let (b2, c2) := cas_25 b1 c
  let (a3, b3) := cas_25 a1 b2
  (a3, b3, c2)

theorem sort3_25_ordered (a b c : Nat) :
    let (x, y, z) := sort3_25 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_25, cas_25]; omega

theorem sort3_25_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_25 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_25, cas_25]; omega
