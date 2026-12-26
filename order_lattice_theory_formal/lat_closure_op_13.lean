/-! # lat_closure_op_13
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 14.
-/
/-- Rounds `n` up to the next multiple of `14` (or keeps it if already a multiple). -/
def ceilMul13 (n : Nat) : Nat := ((n + 13) / 14) * 14

/-- Extensivity: `n ≤ ceilMul13 n`. -/
theorem ceilMul13_extensive (n : Nat) : n ≤ ceilMul13 n := by
  dsimp [ceilMul13]
  omega

/-- Idempotence: `ceilMul13 (ceilMul13 n) = ceilMul13 n`. -/
theorem ceilMul13_idem (n : Nat) : ceilMul13 (ceilMul13 n) = ceilMul13 n := by
  dsimp [ceilMul13]
  omega

/-- Monotonicity: `a ≤ b → ceilMul13 a ≤ ceilMul13 b`. -/
theorem ceilMul13_mono {a b : Nat} (h : a ≤ b) : ceilMul13 a ≤ ceilMul13 b := by
  dsimp [ceilMul13]
  omega

/-- Fixed point at zero. -/
theorem ceilMul13_zero : ceilMul13 0 = 0 := by
  decide
