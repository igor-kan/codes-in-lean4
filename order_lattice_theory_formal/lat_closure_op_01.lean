/-! # lat_closure_op_01
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 2.
-/
/-- Rounds `n` up to the next multiple of `2` (or keeps it if already a multiple). -/
def ceilMul1 (n : Nat) : Nat := ((n + 1) / 2) * 2

/-- Extensivity: `n ≤ ceilMul1 n`. -/
theorem ceilMul1_extensive (n : Nat) : n ≤ ceilMul1 n := by
  dsimp [ceilMul1]
  omega

/-- Idempotence: `ceilMul1 (ceilMul1 n) = ceilMul1 n`. -/
theorem ceilMul1_idem (n : Nat) : ceilMul1 (ceilMul1 n) = ceilMul1 n := by
  dsimp [ceilMul1]
  omega

/-- Monotonicity: `a ≤ b → ceilMul1 a ≤ ceilMul1 b`. -/
theorem ceilMul1_mono {a b : Nat} (h : a ≤ b) : ceilMul1 a ≤ ceilMul1 b := by
  dsimp [ceilMul1]
  omega

/-- Fixed point at zero. -/
theorem ceilMul1_zero : ceilMul1 0 = 0 := by
  decide
