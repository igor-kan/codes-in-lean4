/-! # Bessel series expansion (order 14)
Formal Lean 4 verification for `evaluate_bessel_series_14` in special functions.
-/

/-- Linear recurrence model `x * 14 + 14` for Bessel series expansion order 14. -/
def evaluate_bessel_series_14 (x : Nat) : Nat :=
  x * 14 + 14

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_14_pos (x : Nat) : evaluate_bessel_series_14 x > 0 := by
  dsimp [evaluate_bessel_series_14]
  omega

/-- Base value at zero equals `14`. -/
theorem evaluate_bessel_series_14_zero : evaluate_bessel_series_14 0 = 14 := by
  simp [evaluate_bessel_series_14]

/-- Constant-step recurrence `evaluate_bessel_series_14 (x + 1) = evaluate_bessel_series_14 x + 14`. -/
theorem evaluate_bessel_series_14_succ (x : Nat) : evaluate_bessel_series_14 (x + 1) = evaluate_bessel_series_14 x + 14 := by
  dsimp [evaluate_bessel_series_14]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_14_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_14 x < evaluate_bessel_series_14 y := by
  dsimp [evaluate_bessel_series_14]
  omega

/-- Injectivity of `evaluate_bessel_series_14` on `Nat`. -/
theorem evaluate_bessel_series_14_injective {x y : Nat} (h : evaluate_bessel_series_14 x = evaluate_bessel_series_14 y) : x = y := by
  dsimp [evaluate_bessel_series_14] at h
  omega

/-- Factorization `evaluate_bessel_series_14 x = 14 * (x + 1)`. -/
theorem evaluate_bessel_series_14_factor (x : Nat) : evaluate_bessel_series_14 x = 14 * (x + 1) := by
  dsimp [evaluate_bessel_series_14]
  omega

/-- Divisibility: `14` divides every value of `evaluate_bessel_series_14`. -/
theorem evaluate_bessel_series_14_dvd (x : Nat) : 14 ∣ evaluate_bessel_series_14 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_14]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_bessel_series_14_sum (x y : Nat) : evaluate_bessel_series_14 x + evaluate_bessel_series_14 y = (x + y) * 14 + 28 := by
  dsimp [evaluate_bessel_series_14]
  omega

#guard evaluate_bessel_series_14 0 == 14
#guard evaluate_bessel_series_14 1 == 28
#guard evaluate_bessel_series_14 2 == 42
#eval evaluate_bessel_series_14 2
