/-! # sort_network_cas_18
Verified compare-and-swap sorting network identities module #18.
-/
def cas_18 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_18_ordered (a b : Nat) : (cas_18 a b).1 ≤ (cas_18 a b).2 := by
  dsimp [cas_18]; omega

theorem cas_18_sum_pres (a b : Nat) : (cas_18 a b).1 + (cas_18 a b).2 = a + b := by
  dsimp [cas_18]; omega

theorem cas_18_idem (a b : Nat) :
    cas_18 (cas_18 a b).1 (cas_18 a b).2 = cas_18 a b := by
  dsimp [cas_18]; ext <;> omega

theorem cas_18_comm (a b : Nat) : cas_18 a b = cas_18 b a := by
  dsimp [cas_18]; ext <;> omega

def sort3_18 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_18 a b
  let (b2, c2) := cas_18 b1 c
  let (a3, b3) := cas_18 a1 b2
  (a3, b3, c2)

theorem sort3_18_ordered (a b c : Nat) :
    let (x, y, z) := sort3_18 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_18, cas_18]; omega

theorem sort3_18_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_18 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_18, cas_18]; omega
