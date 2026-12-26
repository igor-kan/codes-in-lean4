/-! # lat_closure_op_07
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 8.
-/
/-- Rounds `n` up to the next multiple of `8` (or keeps it if already a multiple). -/
def ceilMul7 (n : Nat) : Nat := ((n + 7) / 8) * 8

/-- Extensivity: `n ≤ ceilMul7 n`. -/
theorem ceilMul7_extensive (n : Nat) : n ≤ ceilMul7 n := by
  dsimp [ceilMul7]
  omega

/-- Idempotence: `ceilMul7 (ceilMul7 n) = ceilMul7 n`. -/
theorem ceilMul7_idem (n : Nat) : ceilMul7 (ceilMul7 n) = ceilMul7 n := by
  dsimp [ceilMul7]
  omega

/-- Monotonicity: `a ≤ b → ceilMul7 a ≤ ceilMul7 b`. -/
theorem ceilMul7_mono {a b : Nat} (h : a ≤ b) : ceilMul7 a ≤ ceilMul7 b := by
  dsimp [ceilMul7]
  omega

/-- Fixed point at zero. -/
theorem ceilMul7_zero : ceilMul7 0 = 0 := by
  decide
