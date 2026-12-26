/-! # Bessel series expansion (order 29)
Formal Lean 4 verification for `evaluate_bessel_series_29` in special functions.
-/

/-- Linear recurrence model `x * 29 + 29` for Bessel series expansion order 29. -/
def evaluate_bessel_series_29 (x : Nat) : Nat :=
  x * 29 + 29

/-- Positivity for every natural input. -/
theorem evaluate_bessel_series_29_pos (x : Nat) : evaluate_bessel_series_29 x > 0 := by
  dsimp [evaluate_bessel_series_29]
  omega

/-- Base value at zero equals `29`. -/
theorem evaluate_bessel_series_29_zero : evaluate_bessel_series_29 0 = 29 := by
  simp [evaluate_bessel_series_29]

/-- Constant-step recurrence `evaluate_bessel_series_29 (x + 1) = evaluate_bessel_series_29 x + 29`. -/
theorem evaluate_bessel_series_29_succ (x : Nat) : evaluate_bessel_series_29 (x + 1) = evaluate_bessel_series_29 x + 29 := by
  dsimp [evaluate_bessel_series_29]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem evaluate_bessel_series_29_strict_mono {x y : Nat} (h : x < y) : evaluate_bessel_series_29 x < evaluate_bessel_series_29 y := by
  dsimp [evaluate_bessel_series_29]
  omega

/-- Injectivity of `evaluate_bessel_series_29` on `Nat`. -/
theorem evaluate_bessel_series_29_injective {x y : Nat} (h : evaluate_bessel_series_29 x = evaluate_bessel_series_29 y) : x = y := by
  dsimp [evaluate_bessel_series_29] at h
  omega

/-- Factorization `evaluate_bessel_series_29 x = 29 * (x + 1)`. -/
theorem evaluate_bessel_series_29_factor (x : Nat) : evaluate_bessel_series_29 x = 29 * (x + 1) := by
  dsimp [evaluate_bessel_series_29]
  omega

/-- Divisibility: `29` divides every value of `evaluate_bessel_series_29`. -/
theorem evaluate_bessel_series_29_dvd (x : Nat) : 29 ∣ evaluate_bessel_series_29 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [evaluate_bessel_series_29]
  omega

/-- Two-point sum linearity. -/
theorem evaluate_bessel_series_29_sum (x y : Nat) : evaluate_bessel_series_29 x + evaluate_bessel_series_29 y = (x + y) * 29 + 58 := by
  dsimp [evaluate_bessel_series_29]
  omega

#guard evaluate_bessel_series_29 0 == 29
#guard evaluate_bessel_series_29 1 == 58
#guard evaluate_bessel_series_29 2 == 87
#eval evaluate_bessel_series_29 2
