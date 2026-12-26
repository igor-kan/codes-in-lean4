/-! # Bessel series expansion (order 24)
Formal Lean 4 verification for `evaluate_bessel_series_24` in special functions.
-/

/-- Linear recurrence model `x * 24 + 24` for Bessel series expansion order 24. -/
def evaluate_bessel_series_24 (x : Nat) : Nat :=
  x * 24 + 24

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_24_pos (x : Nat) : evaluate_bessel_series_24 x > 0 := by
  dsimp [evaluate_bessel_series_24]
  omega

/-- Base value at zero equals `24`. -/
theorem evaluate_bessel_series_24_zero : evaluate_bessel_series_24 0 = 24 := by
  simp [evaluate_bessel_series_24]

/-- Constant-step recurrence `evaluate_bessel_series_24 (x + 1) = evaluate_bessel_series_24 x + 24`. -/
theorem evaluate_bessel_series_24_succ (x : Nat) : evaluate_bessel_series_24 (x + 1) = evaluate_bessel_series_24 x + 24 := by
  dsimp [evaluate_bessel_series_24]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_24_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_24 x < evaluate_bessel_series_24 y := by
  dsimp [evaluate_bessel_series_24]
  omega

/-- Injectivity of `evaluate_bessel_series_24` on `Nat`. -/
theorem evaluate_bessel_series_24_injective {x y : Nat} (h : evaluate_bessel_series_24 x = evaluate_bessel_series_24 y) : x = y := by
  dsimp [evaluate_bessel_series_24] at h
  omega

/-- Factorization `evaluate_bessel_series_24 x = 24 * (x + 1)`. -/
theorem evaluate_bessel_series_24_factor (x : Nat) : evaluate_bessel_series_24 x = 24 * (x + 1) := by
  dsimp [evaluate_bessel_series_24]
  omega

/-- Divisibility: `24` divides every value of `evaluate_bessel_series_24`. -/
theorem evaluate_bessel_series_24_dvd (x : Nat) : 24 ∣ evaluate_bessel_series_24 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_24]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_bessel_series_24_mono {x y : Nat} (h : x ≤ y) : evaluate_bessel_series_24 x ≤ evaluate_bessel_series_24 y := by
  dsimp [evaluate_bessel_series_24]
  omega

#guard evaluate_bessel_series_24 0 == 24
#guard evaluate_bessel_series_24 1 == 48
#guard evaluate_bessel_series_24 2 == 72
#eval evaluate_bessel_series_24 2
