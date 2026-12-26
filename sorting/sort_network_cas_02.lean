/-! # sort_network_cas_02
Verified compare-and-swap sorting network identities module #2.
-/
def cas_2 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_2_ordered (a b : Nat) : (cas_2 a b).1 ≤ (cas_2 a b).2 := by
  dsimp [cas_2]; omega

theorem cas_2_sum_pres (a b : Nat) : (cas_2 a b).1 + (cas_2 a b).2 = a + b := by
  dsimp [cas_2]; omega

theorem cas_2_idem (a b : Nat) :
    cas_2 (cas_2 a b).1 (cas_2 a b).2 = cas_2 a b := by
  dsimp [cas_2]; ext <;> omega

theorem cas_2_comm (a b : Nat) : cas_2 a b = cas_2 b a := by
  dsimp [cas_2]; ext <;> omega

def sort3_2 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_2 a b
  let (b2, c2) := cas_2 b1 c
  let (a3, b3) := cas_2 a1 b2
  (a3, b3, c2)

theorem sort3_2_ordered (a b c : Nat) :
    let (x, y, z) := sort3_2 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_2, cas_2]; omega

theorem sort3_2_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_2 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_2, cas_2]; omega
