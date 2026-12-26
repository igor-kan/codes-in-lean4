/-! # lat_closure_op_12
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 13.
-/
/-- Rounds `n` up to the next multiple of `13` (or keeps it if already a multiple). -/
def ceilMul12 (n : Nat) : Nat := ((n + 12) / 13) * 13

/-- Extensivity: `n ≤ ceilMul12 n`. -/
theorem ceilMul12_extensive (n : Nat) : n ≤ ceilMul12 n := by
  dsimp [ceilMul12]
  omega

/-- Idempotence: `ceilMul12 (ceilMul12 n) = ceilMul12 n`. -/
theorem ceilMul12_idem (n : Nat) : ceilMul12 (ceilMul12 n) = ceilMul12 n := by
  dsimp [ceilMul12]
  omega

/-- Monotonicity: `a ≤ b → ceilMul12 a ≤ ceilMul12 b`. -/
theorem ceilMul12_mono {a b : Nat} (h : a ≤ b) : ceilMul12 a ≤ ceilMul12 b := by
  dsimp [ceilMul12]
  omega

/-- Fixed point at zero. -/
theorem ceilMul12_zero : ceilMul12 0 = 0 := by
  decide
