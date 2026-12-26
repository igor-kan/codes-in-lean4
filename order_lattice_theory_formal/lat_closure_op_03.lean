/-! # lat_closure_op_03
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 4.
-/
/-- Rounds `n` up to the next multiple of `4` (or keeps it if already a multiple). -/
def ceilMul3 (n : Nat) : Nat := ((n + 3) / 4) * 4

/-- Extensivity: `n ≤ ceilMul3 n`. -/
theorem ceilMul3_extensive (n : Nat) : n ≤ ceilMul3 n := by
  dsimp [ceilMul3]
  omega

/-- Idempotence: `ceilMul3 (ceilMul3 n) = ceilMul3 n`. -/
theorem ceilMul3_idem (n : Nat) : ceilMul3 (ceilMul3 n) = ceilMul3 n := by
  dsimp [ceilMul3]
  omega

/-- Monotonicity: `a ≤ b → ceilMul3 a ≤ ceilMul3 b`. -/
theorem ceilMul3_mono {a b : Nat} (h : a ≤ b) : ceilMul3 a ≤ ceilMul3 b := by
  dsimp [ceilMul3]
  omega

/-- Fixed point at zero. -/
theorem ceilMul3_zero : ceilMul3 0 = 0 := by
  decide
