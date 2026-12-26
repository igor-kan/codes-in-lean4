/-! # sort_network_cas_15
Verified compare-and-swap sorting network identities module #15.
-/
def cas_15 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_15_ordered (a b : Nat) : (cas_15 a b).1 ≤ (cas_15 a b).2 := by
  dsimp [cas_15]; omega

theorem cas_15_sum_pres (a b : Nat) : (cas_15 a b).1 + (cas_15 a b).2 = a + b := by
  dsimp [cas_15]; omega

theorem cas_15_idem (a b : Nat) :
    cas_15 (cas_15 a b).1 (cas_15 a b).2 = cas_15 a b := by
  dsimp [cas_15]; ext <;> omega

theorem cas_15_comm (a b : Nat) : cas_15 a b = cas_15 b a := by
  dsimp [cas_15]; ext <;> omega

def sort3_15 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_15 a b
  let (b2, c2) := cas_15 b1 c
  let (a3, b3) := cas_15 a1 b2
  (a3, b3, c2)

theorem sort3_15_ordered (a b c : Nat) :
    let (x, y, z) := sort3_15 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_15, cas_15]; omega

theorem sort3_15_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_15 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_15, cas_15]; omega
