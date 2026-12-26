/-! # sort_network_cas_13
Verified compare-and-swap sorting network identities module #13.
-/
def cas_13 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_13_ordered (a b : Nat) : (cas_13 a b).1 ≤ (cas_13 a b).2 := by
  dsimp [cas_13]; omega

theorem cas_13_sum_pres (a b : Nat) : (cas_13 a b).1 + (cas_13 a b).2 = a + b := by
  dsimp [cas_13]; omega

theorem cas_13_idem (a b : Nat) :
    cas_13 (cas_13 a b).1 (cas_13 a b).2 = cas_13 a b := by
  dsimp [cas_13]; ext <;> omega

theorem cas_13_comm (a b : Nat) : cas_13 a b = cas_13 b a := by
  dsimp [cas_13]; ext <;> omega

def sort3_13 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_13 a b
  let (b2, c2) := cas_13 b1 c
  let (a3, b3) := cas_13 a1 b2
  (a3, b3, c2)

theorem sort3_13_ordered (a b c : Nat) :
    let (x, y, z) := sort3_13 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_13, cas_13]; omega

theorem sort3_13_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_13 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_13, cas_13]; omega
