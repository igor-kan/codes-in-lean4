namespace NatPowLaw.Core
def natPow (b : Nat) : Nat -> Nat
  | 0 => 1
  | n + 1 => natPow b n * b
theorem natPow_one (b : Nat) : natPow b 1 = b := Nat.one_mul b
theorem natPow_add (b m n : Nat) : natPow b (m + n) = natPow b m * natPow b n := by
  induction n with
  | zero => simp [natPow]
  | succ k ih =>
      simp [natPow, ← Nat.add_assoc, ih, Nat.mul_assoc]
end NatPowLaw.Core
