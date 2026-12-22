namespace PowAddD72.Core
def powNat (b : Nat) : Nat -> Nat
  | 0 => 1
  | n + 1 => powNat b n * b
theorem pow_succ (b n : Nat) : powNat b (n + 1) = powNat b n * b := rfl
theorem pow_one (b : Nat) : powNat b 1 = b := by simp [powNat]
theorem pow_add (b m n : Nat) :
    powNat b (m + n) = powNat b m * powNat b n := by
  induction n with
  | zero => simp [powNat]
  | succ n ih =>
      have h : m + (n + 1) = (m + n) + 1 := by omega
      rw [h, pow_succ, ih, pow_succ, Nat.mul_assoc]
end PowAddD72.Core
