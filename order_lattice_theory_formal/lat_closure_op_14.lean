/-! # lat_closure_op_14
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 15.
-/
/-- Rounds `n` up to the next multiple of `15` (or keeps it if already a multiple). -/
def ceilMul14 (n : Nat) : Nat := ((n + 14) / 15) * 15

/-- Extensivity: `n ≤ ceilMul14 n`. -/
theorem ceilMul14_extensive (n : Nat) : n ≤ ceilMul14 n := by
  dsimp [ceilMul14]
  omega

/-- Idempotence: `ceilMul14 (ceilMul14 n) = ceilMul14 n`. -/
theorem ceilMul14_idem (n : Nat) : ceilMul14 (ceilMul14 n) = ceilMul14 n := by
  dsimp [ceilMul14]
  omega

/-- Monotonicity: `a ≤ b → ceilMul14 a ≤ ceilMul14 b`. -/
theorem ceilMul14_mono {a b : Nat} (h : a ≤ b) : ceilMul14 a ≤ ceilMul14 b := by
  dsimp [ceilMul14]
  omega

/-- Fixed point at zero. -/
theorem ceilMul14_zero : ceilMul14 0 = 0 := by
  decide
