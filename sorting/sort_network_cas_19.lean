/-! # sort_network_cas_19
Verified compare-and-swap sorting network identities module #19.
-/
def cas_19 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_19_ordered (a b : Nat) : (cas_19 a b).1 ≤ (cas_19 a b).2 := by
  dsimp [cas_19]; omega

theorem cas_19_sum_pres (a b : Nat) : (cas_19 a b).1 + (cas_19 a b).2 = a + b := by
  dsimp [cas_19]; omega

theorem cas_19_idem (a b : Nat) :
    cas_19 (cas_19 a b).1 (cas_19 a b).2 = cas_19 a b := by
  dsimp [cas_19]; ext <;> omega

theorem cas_19_comm (a b : Nat) : cas_19 a b = cas_19 b a := by
  dsimp [cas_19]; ext <;> omega

def sort3_19 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_19 a b
  let (b2, c2) := cas_19 b1 c
  let (a3, b3) := cas_19 a1 b2
  (a3, b3, c2)

theorem sort3_19_ordered (a b c : Nat) :
    let (x, y, z) := sort3_19 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_19, cas_19]; omega

theorem sort3_19_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_19 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_19, cas_19]; omega
