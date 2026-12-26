/-! # lat_closure_op_04
Closure operator laws (extensive, monotone, idempotent) rounding to multiples of 5.
-/
/-- Rounds `n` up to the next multiple of `5` (or keeps it if already a multiple). -/
def ceilMul4 (n : Nat) : Nat := ((n + 4) / 5) * 5

/-- Extensivity: `n ≤ ceilMul4 n`. -/
theorem ceilMul4_extensive (n : Nat) : n ≤ ceilMul4 n := by
  dsimp [ceilMul4]
  omega

/-- Idempotence: `ceilMul4 (ceilMul4 n) = ceilMul4 n`. -/
theorem ceilMul4_idem (n : Nat) : ceilMul4 (ceilMul4 n) = ceilMul4 n := by
  dsimp [ceilMul4]
  omega

/-- Monotonicity: `a ≤ b → ceilMul4 a ≤ ceilMul4 b`. -/
theorem ceilMul4_mono {a b : Nat} (h : a ≤ b) : ceilMul4 a ≤ ceilMul4 b := by
  dsimp [ceilMul4]
  omega

/-- Fixed point at zero. -/
theorem ceilMul4_zero : ceilMul4 0 = 0 := by
  decide
