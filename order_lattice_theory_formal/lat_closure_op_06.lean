/-! # lat_closure_op_06
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 7.
-/
/-- Rounds `n` up to the next multiple of `7` (or keeps it if already a multiple). -/
def ceilMul6 (n : Nat) : Nat := ((n + 6) / 7) * 7

/-- Extensivity: `n ≤ ceilMul6 n`. -/
theorem ceilMul6_extensive (n : Nat) : n ≤ ceilMul6 n := by
  dsimp [ceilMul6]
  omega

/-- Idempotence: `ceilMul6 (ceilMul6 n) = ceilMul6 n`. -/
theorem ceilMul6_idem (n : Nat) : ceilMul6 (ceilMul6 n) = ceilMul6 n := by
  dsimp [ceilMul6]
  omega

/-- Monotonicity: `a ≤ b → ceilMul6 a ≤ ceilMul6 b`. -/
theorem ceilMul6_mono {a b : Nat} (h : a ≤ b) : ceilMul6 a ≤ ceilMul6 b := by
  dsimp [ceilMul6]
  omega

/-- Fixed point at zero. -/
theorem ceilMul6_zero : ceilMul6 0 = 0 := by
  decide
