/-! # sort_network_cas_03
Verified compare-and-swap sorting network identities module #3.
-/
def cas_3 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_3_ordered (a b : Nat) : (cas_3 a b).1 ≤ (cas_3 a b).2 := by
  dsimp [cas_3]; omega

theorem cas_3_sum_pres (a b : Nat) : (cas_3 a b).1 + (cas_3 a b).2 = a + b := by
  dsimp [cas_3]; omega

theorem cas_3_idem (a b : Nat) :
    cas_3 (cas_3 a b).1 (cas_3 a b).2 = cas_3 a b := by
  dsimp [cas_3]; ext <;> omega

theorem cas_3_comm (a b : Nat) : cas_3 a b = cas_3 b a := by
  dsimp [cas_3]; ext <;> omega

def sort3_3 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_3 a b
  let (b2, c2) := cas_3 b1 c
  let (a3, b3) := cas_3 a1 b2
  (a3, b3, c2)

theorem sort3_3_ordered (a b c : Nat) :
    let (x, y, z) := sort3_3 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_3, cas_3]; omega

theorem sort3_3_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_3 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_3, cas_3]; omega
