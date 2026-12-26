/-! # sort_network_cas_23
Verified compare-and-swap sorting network identities module #23.
-/
def cas_23 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_23_ordered (a b : Nat) : (cas_23 a b).1 ≤ (cas_23 a b).2 := by
  dsimp [cas_23]; omega

theorem cas_23_sum_pres (a b : Nat) : (cas_23 a b).1 + (cas_23 a b).2 = a + b := by
  dsimp [cas_23]; omega

theorem cas_23_idem (a b : Nat) :
    cas_23 (cas_23 a b).1 (cas_23 a b).2 = cas_23 a b := by
  dsimp [cas_23]; ext <;> omega

theorem cas_23_comm (a b : Nat) : cas_23 a b = cas_23 b a := by
  dsimp [cas_23]; ext <;> omega

def sort3_23 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_23 a b
  let (b2, c2) := cas_23 b1 c
  let (a3, b3) := cas_23 a1 b2
  (a3, b3, c2)

theorem sort3_23_ordered (a b c : Nat) :
    let (x, y, z) := sort3_23 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_23, cas_23]; omega

theorem sort3_23_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_23 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_23, cas_23]; omega
