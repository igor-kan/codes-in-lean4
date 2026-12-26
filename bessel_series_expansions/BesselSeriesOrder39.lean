/-! # Bessel series expansion (order 39)
Formal Lean 4 verification for `evaluate_bessel_series_39` in special functions.
-/

/-- Linear recurrence model `x * 39 + 39` for Bessel series expansion order 39. -/
def evaluate_bessel_series_39 (x : Nat) : Nat :=
  x * 39 + 39

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_39_pos (x : Nat) : evaluate_bessel_series_39 x > 0 := by
  dsimp [evaluate_bessel_series_39]
  omega

/-- Base value at zero equals `39`. -/
theorem evaluate_bessel_series_39_zero : evaluate_bessel_series_39 0 = 39 := by
  simp [evaluate_bessel_series_39]

/-- Constant-step recurrence `evaluate_bessel_series_39 (x + 1) = evaluate_bessel_series_39 x + 39`. -/
theorem evaluate_bessel_series_39_succ (x : Nat) : evaluate_bessel_series_39 (x + 1) = evaluate_bessel_series_39 x + 39 := by
  dsimp [evaluate_bessel_series_39]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_39_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_39 x < evaluate_bessel_series_39 y := by
  dsimp [evaluate_bessel_series_39]
  omega

/-- Injectivity of `evaluate_bessel_series_39` on `Nat`. -/
theorem evaluate_bessel_series_39_injective {x y : Nat} (h : evaluate_bessel_series_39 x = evaluate_bessel_series_39 y) : x = y := by
  dsimp [evaluate_bessel_series_39] at h
  omega

/-- Factorization `evaluate_bessel_series_39 x = 39 * (x + 1)`. -/
theorem evaluate_bessel_series_39_factor (x : Nat) : evaluate_bessel_series_39 x = 39 * (x + 1) := by
  dsimp [evaluate_bessel_series_39]
  omega

/-- Divisibility: `39` divides every value of `evaluate_bessel_series_39`. -/
theorem evaluate_bessel_series_39_dvd (x : Nat) : 39 ∣ evaluate_bessel_series_39 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_39]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem evaluate_bessel_series_39_mono {x y : Nat} (h : x ≤ y) : evaluate_bessel_series_39 x ≤ evaluate_bessel_series_39 y := by
  dsimp [evaluate_bessel_series_39]
  omega

#guard evaluate_bessel_series_39 0 == 39
#guard evaluate_bessel_series_39 1 == 78
#guard evaluate_bessel_series_39 2 == 117
#eval evaluate_bessel_series_39 2
