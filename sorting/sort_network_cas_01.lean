/-! # sort_network_cas_01
Verified compare-and-swap sorting network identities module #1.
-/
def cas_1 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_1_ordered (a b : Nat) : (cas_1 a b).1 ≤ (cas_1 a b).2 := by
  dsimp [cas_1]; omega

theorem cas_1_sum_pres (a b : Nat) : (cas_1 a b).1 + (cas_1 a b).2 = a + b := by
  dsimp [cas_1]; omega

theorem cas_1_idem (a b : Nat) :
    cas_1 (cas_1 a b).1 (cas_1 a b).2 = cas_1 a b := by
  dsimp [cas_1]; ext <;> omega

theorem cas_1_comm (a b : Nat) : cas_1 a b = cas_1 b a := by
  dsimp [cas_1]; ext <;> omega

def sort3_1 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_1 a b
  let (b2, c2) := cas_1 b1 c
  let (a3, b3) := cas_1 a1 b2
  (a3, b3, c2)

theorem sort3_1_ordered (a b c : Nat) :
    let (x, y, z) := sort3_1 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_1, cas_1]; omega

theorem sort3_1_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_1 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_1, cas_1]; omega
