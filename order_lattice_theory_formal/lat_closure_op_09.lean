/-! # lat_closure_op_09
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 10.
-/
/-- Rounds `n` up to the next multiple of `10` (or keeps it if already a multiple). -/
def ceilMul9 (n : Nat) : Nat := ((n + 9) / 10) * 10

/-- Extensivity: `n ≤ ceilMul9 n`. -/
theorem ceilMul9_extensive (n : Nat) : n ≤ ceilMul9 n := by
  dsimp [ceilMul9]
  omega

/-- Idempotence: `ceilMul9 (ceilMul9 n) = ceilMul9 n`. -/
theorem ceilMul9_idem (n : Nat) : ceilMul9 (ceilMul9 n) = ceilMul9 n := by
  dsimp [ceilMul9]
  omega

/-- Monotonicity: `a ≤ b → ceilMul9 a ≤ ceilMul9 b`. -/
theorem ceilMul9_mono {a b : Nat} (h : a ≤ b) : ceilMul9 a ≤ ceilMul9 b := by
  dsimp [ceilMul9]
  omega

/-- Fixed point at zero. -/
theorem ceilMul9_zero : ceilMul9 0 = 0 := by
  decide
