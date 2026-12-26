/-! # lat_closure_op_15
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 16.
-/
/-- Rounds `n` up to the next multiple of `16` (or keeps it if already a multiple). -/
def ceilMul15 (n : Nat) : Nat := ((n + 15) / 16) * 16

/-- Extensivity: `n ≤ ceilMul15 n`. -/
theorem ceilMul15_extensive (n : Nat) : n ≤ ceilMul15 n := by
  dsimp [ceilMul15]
  omega

/-- Idempotence: `ceilMul15 (ceilMul15 n) = ceilMul15 n`. -/
theorem ceilMul15_idem (n : Nat) : ceilMul15 (ceilMul15 n) = ceilMul15 n := by
  dsimp [ceilMul15]
  omega

/-- Monotonicity: `a ≤ b → ceilMul15 a ≤ ceilMul15 b`. -/
theorem ceilMul15_mono {a b : Nat} (h : a ≤ b) : ceilMul15 a ≤ ceilMul15 b := by
  dsimp [ceilMul15]
  omega

/-- Fixed point at zero. -/
theorem ceilMul15_zero : ceilMul15 0 = 0 := by
  decide
