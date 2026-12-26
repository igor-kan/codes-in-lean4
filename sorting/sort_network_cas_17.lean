/-! # sort_network_cas_17
Verified compare-and-swap sorting network identities module #17.
-/
def cas_17 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_17_ordered (a b : Nat) : (cas_17 a b).1 ≤ (cas_17 a b).2 := by
  dsimp [cas_17]; omega

theorem cas_17_sum_pres (a b : Nat) : (cas_17 a b).1 + (cas_17 a b).2 = a + b := by
  dsimp [cas_17]; omega

theorem cas_17_idem (a b : Nat) :
    cas_17 (cas_17 a b).1 (cas_17 a b).2 = cas_17 a b := by
  dsimp [cas_17]; ext <;> omega

theorem cas_17_comm (a b : Nat) : cas_17 a b = cas_17 b a := by
  dsimp [cas_17]; ext <;> omega

def sort3_17 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_17 a b
  let (b2, c2) := cas_17 b1 c
  let (a3, b3) := cas_17 a1 b2
  (a3, b3, c2)

theorem sort3_17_ordered (a b c : Nat) :
    let (x, y, z) := sort3_17 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_17, cas_17]; omega

theorem sort3_17_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_17 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_17, cas_17]; omega
