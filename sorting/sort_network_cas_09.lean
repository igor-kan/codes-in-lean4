/-! # sort_network_cas_09
Verified compare-and-swap sorting network identities module #9.
-/
def cas_9 (a b : Nat) : Nat × Nat := (min a b, max a b)

theorem cas_9_ordered (a b : Nat) : (cas_9 a b).1 ≤ (cas_9 a b).2 := by
  dsimp [cas_9]; omega

theorem cas_9_sum_pres (a b : Nat) : (cas_9 a b).1 + (cas_9 a b).2 = a + b := by
  dsimp [cas_9]; omega

theorem cas_9_idem (a b : Nat) :
    cas_9 (cas_9 a b).1 (cas_9 a b).2 = cas_9 a b := by
  dsimp [cas_9]; ext <;> omega

theorem cas_9_comm (a b : Nat) : cas_9 a b = cas_9 b a := by
  dsimp [cas_9]; ext <;> omega

def sort3_9 (a b c : Nat) : Nat × Nat × Nat :=
  let (a1, b1) := cas_9 a b
  let (b2, c2) := cas_9 b1 c
  let (a3, b3) := cas_9 a1 b2
  (a3, b3, c2)

theorem sort3_9_ordered (a b c : Nat) :
    let (x, y, z) := sort3_9 a b c
    x ≤ y ∧ y ≤ z := by
  dsimp [sort3_9, cas_9]; omega

theorem sort3_9_sum_pres (a b c : Nat) :
    let (x, y, z) := sort3_9 a b c
    x + y + z = a + b + c := by
  dsimp [sort3_9, cas_9]; omega
