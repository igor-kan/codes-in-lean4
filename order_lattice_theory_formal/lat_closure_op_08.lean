/-! # lat_closure_op_08
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 9.
-/
/-- Rounds `n` up to the next multiple of `9` (or keeps it if already a multiple). -/
def ceilMul8 (n : Nat) : Nat := ((n + 8) / 9) * 9

/-- Extensivity: `n ≤ ceilMul8 n`. -/
theorem ceilMul8_extensive (n : Nat) : n ≤ ceilMul8 n := by
  dsimp [ceilMul8]
  omega

/-- Idempotence: `ceilMul8 (ceilMul8 n) = ceilMul8 n`. -/
theorem ceilMul8_idem (n : Nat) : ceilMul8 (ceilMul8 n) = ceilMul8 n := by
  dsimp [ceilMul8]
  omega

/-- Monotonicity: `a ≤ b → ceilMul8 a ≤ ceilMul8 b`. -/
theorem ceilMul8_mono {a b : Nat} (h : a ≤ b) : ceilMul8 a ≤ ceilMul8 b := by
  dsimp [ceilMul8]
  omega

/-- Fixed point at zero. -/
theorem ceilMul8_zero : ceilMul8 0 = 0 := by
  decide
