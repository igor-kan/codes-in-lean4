namespace ParityNat.Core
def isEven : Nat -> Bool
  | 0 => true
  | 1 => false
  | n + 2 => isEven n
theorem isEven_succ (n : Nat) : isEven (n + 1) = !(isEven n) := by
  induction n with
  | zero => rfl
  | succ k ih =>
      simp [isEven, ih]
theorem isEven_two_mul (n : Nat) : isEven (2 * n) = true := by
  induction n with
  | zero => rfl
  | succ k ih =>
      have h : 2 * (k + 1) = 2 * k + 2 := by omega
      rw [h]
      simp [isEven, ih]
end ParityNat.Core
