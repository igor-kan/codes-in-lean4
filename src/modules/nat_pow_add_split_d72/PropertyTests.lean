namespace PowAddD72.PropTests
def powNat (b : Nat) : Nat -> Nat
  | 0 => 1
  | n + 1 => powNat b n * b
theorem add_law (b m n : Nat) :
    powNat b (m + n) = powNat b m * powNat b n := by
  induction n with
  | zero => simp [powNat]
  | succ n ih =>
      have h : m + (n + 1) = (m + n) + 1 := by omega
      rw [h, powNat, ih, powNat, Nat.mul_assoc]
theorem one_law (b : Nat) : powNat b 1 = b := by simp [powNat]
theorem zero_law (b : Nat) : powNat b 0 = 1 := rfl
end PowAddD72.PropTests
