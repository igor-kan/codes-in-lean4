/-! # lat_closure_op_02
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 3.
-/
/-- Rounds `n` up to the next multiple of `3` (or keeps it if already a multiple). -/
def ceilMul2 (n : Nat) : Nat := ((n + 2) / 3) * 3

/-- Extensivity: `n ≤ ceilMul2 n`. -/
theorem ceilMul2_extensive (n : Nat) : n ≤ ceilMul2 n := by
  dsimp [ceilMul2]
  omega

/-- Idempotence: `ceilMul2 (ceilMul2 n) = ceilMul2 n`. -/
theorem ceilMul2_idem (n : Nat) : ceilMul2 (ceilMul2 n) = ceilMul2 n := by
  dsimp [ceilMul2]
  omega

/-- Monotonicity: `a ≤ b → ceilMul2 a ≤ ceilMul2 b`. -/
theorem ceilMul2_mono {a b : Nat} (h : a ≤ b) : ceilMul2 a ≤ ceilMul2 b := by
  dsimp [ceilMul2]
  omega

/-- Fixed point at zero. -/
theorem ceilMul2_zero : ceilMul2 0 = 0 := by
  decide
