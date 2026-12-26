/-! # sort_network_cas_11
Verified compare-and-swap sorting network identities module #11.
-/
def cas_11 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_11_ordered (a b : Nat) : (cas_11 a b).1 ≤ (cas_11 a b).2 := by
  dsimp [cas_11]; omega

theorem cas_11_sum_pres (a b : Nat) : (cas_11 a b).1 + (cas_11 a b).2 = a + b := by
  dsimp [cas_11]; omega

theorem cas_11_idem (a b : Nat) :
    cas_11 (cas_11 a b).1 (cas_11 a b).2 = cas_11 a b := by
  dsimp [cas_11]; ext <;> omega

theorem cas_11_comm (a b : Nat) : cas_11 a b = cas_11 b a := by
  dsimp [cas_11]; ext <;> omega

def sort3_11 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_11 a b
  let (b2, c2) := cas_11 b1 c
  let (a3, b3) := cas_11 a1 b2
  (a3, b3, c2)

theorem sort3_11_ordered (a b c : Nat) :
    let (x, y, z) := sort3_11 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_11, cas_11]; omega

theorem sort3_11_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_11 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_11, cas_11]; omega
