/-! # sort_network_cas_10
Verified compare-and-swap sorting network identities module #10.
-/
def cas_10 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_10_ordered (a b : Nat) : (cas_10 a b).1 ≤ (cas_10 a b).2 := by
  dsimp [cas_10]; omega

theorem cas_10_sum_pres (a b : Nat) : (cas_10 a b).1 + (cas_10 a b).2 = a + b := by
  dsimp [cas_10]; omega

theorem cas_10_idem (a b : Nat) :
    cas_10 (cas_10 a b).1 (cas_10 a b).2 = cas_10 a b := by
  dsimp [cas_10]; ext <;> omega

theorem cas_10_comm (a b : Nat) : cas_10 a b = cas_10 b a := by
  dsimp [cas_10]; ext <;> omega

def sort3_10 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_10 a b
  let (b2, c2) := cas_10 b1 c
  let (a3, b3) := cas_10 a1 b2
  (a3, b3, c2)

theorem sort3_10_ordered (a b c : Nat) :
    let (x, y, z) := sort3_10 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_10, cas_10]; omega

theorem sort3_10_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_10 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_10, cas_10]; omega
