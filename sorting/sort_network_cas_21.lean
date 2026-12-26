/-! # sort_network_cas_21
Verified compare-and-swap sorting network identities module #21.
-/
def cas_21 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_21_ordered (a b : Nat) : (cas_21 a b).1 ≤ (cas_21 a b).2 := by
  dsimp [cas_21]; omega

theorem cas_21_sum_pres (a b : Nat) : (cas_21 a b).1 + (cas_21 a b).2 = a + b := by
  dsimp [cas_21]; omega

theorem cas_21_idem (a b : Nat) :
    cas_21 (cas_21 a b).1 (cas_21 a b).2 = cas_21 a b := by
  dsimp [cas_21]; ext <;> omega

theorem cas_21_comm (a b : Nat) : cas_21 a b = cas_21 b a := by
  dsimp [cas_21]; ext <;> omega

def sort3_21 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_21 a b
  let (b2, c2) := cas_21 b1 c
  let (a3, b3) := cas_21 a1 b2
  (a3, b3, c2)

theorem sort3_21_ordered (a b c : Nat) :
    let (x, y, z) := sort3_21 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_21, cas_21]; omega

theorem sort3_21_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_21 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_21, cas_21]; omega
