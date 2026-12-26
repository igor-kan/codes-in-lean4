/-! # lat_closure_op_05
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 6.
-/
/-- Rounds `n` up to the next multiple of `6` (or keeps it if already a multiple). -/
def ceilMul5 (n : Nat) : Nat := ((n + 5) / 6) * 6

/-- Extensivity: `n ≤ ceilMul5 n`. -/
theorem ceilMul5_extensive (n : Nat) : n ≤ ceilMul5 n := by
  dsimp [ceilMul5]
  omega

/-- Idempotence: `ceilMul5 (ceilMul5 n) = ceilMul5 n`. -/
theorem ceilMul5_idem (n : Nat) : ceilMul5 (ceilMul5 n) = ceilMul5 n := by
  dsimp [ceilMul5]
  omega

/-- Monotonicity: `a ≤ b → ceilMul5 a ≤ ceilMul5 b`. -/
theorem ceilMul5_mono {a b : Nat} (h : a ≤ b) : ceilMul5 a ≤ ceilMul5 b := by
  dsimp [ceilMul5]
  omega

/-- Fixed point at zero. -/
theorem ceilMul5_zero : ceilMul5 0 = 0 := by
  decide
