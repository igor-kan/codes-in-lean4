/-! # sort_network_cas_12
Verified compare-and-swap sorting network identities module #12.
-/
def cas_12 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_12_ordered (a b : Nat) : (cas_12 a b).1 ≤ (cas_12 a b).2 := by
  dsimp [cas_12]; omega

theorem cas_12_sum_pres (a b : Nat) : (cas_12 a b).1 + (cas_12 a b).2 = a + b := by
  dsimp [cas_12]; omega

theorem cas_12_idem (a b : Nat) :
    cas_12 (cas_12 a b).1 (cas_12 a b).2 = cas_12 a b := by
  dsimp [cas_12]; ext <;> omega

theorem cas_12_comm (a b : Nat) : cas_12 a b = cas_12 b a := by
  dsimp [cas_12]; ext <;> omega

def sort3_12 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_12 a b
  let (b2, c2) := cas_12 b1 c
  let (a3, b3) := cas_12 a1 b2
  (a3, b3, c2)

theorem sort3_12_ordered (a b c : Nat) :
    let (x, y, z) := sort3_12 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_12, cas_12]; omega

theorem sort3_12_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_12 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_12, cas_12]; omega
